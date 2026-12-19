proc userDrawHotSpots { { filename "" } } {
    global env
    set hotspotfilename $filename
    if { $hotspotfilename == "" } {
        if { [ is_common_ui_mode ] } {
            eval_legacy { reportCongestion -hotspot > userDrawHotSpots.txt }
        } else {
            reportCongestion -hotspot > userDrawHotSpots.txt
        }
        set hotspotfilename "userDrawHotSpots.txt"
    } elseif { [ file exists $filename ] == 0 } {
        puts "ERROR:  Cannot find hot spot file named $filename"
        return
    }
    set f [ open $hotspotfilename "r" ]
    gets $f buf
    while { ( [ eof $f ] == 0 ) && ( [ string first " top " $buf ] == -1 ) } {
        gets $f buf
    }
    while { [ eof $f ] == 0 } {
        gets $f buf
        if { [ string first "BBox" $buf ] != -1 } {
            set coords [ regexp -inline -all -- {[-0-9.]+} $buf ]
            if { [ llength $coords ] >= 4 } {
                set x1 [ lindex $coords 0 ]
                set y1 [ lindex $coords 1 ]
                set x2 [ lindex $coords 2 ]
                set y2 [ lindex $coords 3 ]
                if { [ is_common_ui_mode ] } {
                    eval_legacy { addMarker -type hotspot -bbox "$x1 $y1 $x2 $y2" }
                } else {
                    addMarker -type hotspot -bbox "$x1 $y1 $x2 $y2"
                }
            }
        }
    }
    close $f
}

