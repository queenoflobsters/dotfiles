#!/usr/bin/env fish

function mischievous --description "Launch Jackett and qBittorrent via mullrun if available"
    if type -q mullrun
        mullrun jackett &
        mullrun qbittorrent &
    else
        jackett &
        qbittorrent &
    end
end

if not string match -q -- "*from sourcing file*" (status)
    mischievous $argv
end
