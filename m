Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B3DF606A337
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 02:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XeNLheXz
Received: by kanga.kvack.org (Postfix)
	id 06ECA6B05B0; Sun, 20 Dec 2026 21:38:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01FD06B05B1; Sun, 20 Dec 2026 21:38:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E51686B05B2; Sun, 20 Dec 2026 21:38:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AC4786B05B0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:38:02 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3114AA9510
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:38:02 +0000 (UTC)
X-FDA: 85566430404.07.A6E3A92
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf10.hostedemail.com (Postfix) with ESMTP id 98979C0004
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:37:59 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=XeNLheXz;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf10.hostedemail.com: domain of gshan@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=gshan@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797820680;
	b=UtgsHbUXKAKuGRJcqXsAD0a5mjACbsK+6zh0Y93MXla0e9SX9vQv5lWxxOfFqFSeShMs+D
	m41b/bLzjOWJiELPD8PQOMyoqEOxChHyylv5RsbsApFvRvedB3tzvKbI2prNiCAfeKgfQr
	PvtSRgaC7DVlScdvOKqM8wOi8SaxhRg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797820680;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7cjYqg7Hlbybx11FawQHeMmO6aoyOePnqArfP4YE+9M=;
	b=OGmWGSCwfy8E4VuXdsg36hKeuLW6lYuxY1sCyzoQQtc86Lv+yrFFzhUba6hQuV1Ziqpe5Z
	p2Ee8eaF4k4ha0+bd+0hu/Vvhb1McjYWFU2Hj2HIqpqYAUk6aIeJDVXui44tAj/aiSeZZj
	m3ZqEFGxES6zPhO5MaqHXmBf/9DbPZM=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=XeNLheXz;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf10.hostedemail.com: domain of gshan@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=gshan@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797820679;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7cjYqg7Hlbybx11FawQHeMmO6aoyOePnqArfP4YE+9M=;
	b=XeNLheXz7eneOXxWThobNw+7HipMZ4OMdmoBOKFX9JQgVgQIPjgO1Rlx3P9WGPHEoWQTFK
	qxZaCS29HDyC0vf9n4ivnYHTu7+jAkXsuUY1UZSe7dY1G3VnwJNnGdE2kRB/TVAiINKuqk
	xUqQ9V5YJFg2dnjTyPi1fzcrsOmBcoY=
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-249-VD0k1HukPMKPqnlcivk1lA-1; Mon, 21 Dec 2026 02:37:55 +0000
X-MC-Unique: VD0k1HukPMKPqnlcivk1lA-1
X-Mimecast-MFC-AGG-ID: VD0k1HukPMKPqnlcivk1lA_1797820675
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso5318827eec.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 18:37:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797820675; x=1798425475;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7cjYqg7Hlbybx11FawQHeMmO6aoyOePnqArfP4YE+9M=;
        b=zFnLw2VokPq+9NjCBN3bllT521pbZ+5RJ+mzsC6SuJVhY3EocyMQhxHbFgzsDhBFtF
         ECzxbbadf3yBk8UjXlEu7wLsLv+PHkUPbcSOB0c4KSrYATbY9UoFFrqeJ8hMvRaEja3D
         9jxpJQ7pd2VXlolvJ3Z1G4zcRWb/JB5gYqJ+eJ3nO8Xmd9YkqhJKITCtE9vuECTlj9ob
         5rcsFoTdTXjqw2yxdt+VaZb4Yaez6S7csjbFZyjuGyU0Y4pJw+RWo1XWWApV7UVhRRYq
         Cs6U5cd6s3p4/AXa7mVpgPuaEl0ajYjNvGLtKgnD8DufQBDG8AeI4M77kP2RhWC7AjQj
         Xn1A==
X-Gm-Message-State: AB4q+uFyVzH2MhlD39uTOG59Oau54nCzOFdVlTIArdIP2SxjLtbeS7U/
	wwYAftS6gOJnjF2ub8z9iqANnscU02j25b8QnHaAbRoIQPVDCLDpEb2WNgwVCbMBVPWd8nhwJMz
	AgxelHPzDUBlH7SmPCa81tYp1YRX7dh24ScMcDKtv5wkrFqn4bvg4
X-Gm-Gg: AZFdTZc6nr7NnWHyvT1IuAfkl4sG+xN/Wd04+IPlDRJw1KFw3SHYOAzhgeatZnMUKNH
	bxoQpZZA8bPxZX1tQZiC4rWSXcWBig8oWaa4qS3QeJbE2getfHAQ/o2Mg7yEOkQHbswDEu/Djvj
	V6nsptDRgiP2yefcz9PKZhCUZHnjtUw3Dn4wpvaH3QWXiu+wHuZxKxxCnjsR4jz2HjNo05lMFlx
	fyQs6XWHqjfGNsrHbsTAPuVlpGB5YXXIxJT+C5Dy71uPfY4YBVjgWeA5kJCxtvCMe7YsJCdaoql
	UfPl9UrhxkzyfxDw5Xbcs79rWGIGzEXFMv253gmuc1LbysaBxODK7ggkQGWYKlCs9bChMU/jFsM
	zrA5Bs2CSupRu6V83LO5vfDcFtTJ7WRibS67tykh8MovJO9xzrMDLIXemkhjP8+Bdx64eBI4gof
	PiSHmFD70RmkH9ye7FjBXlfhYkYg==
X-Received: by 2002:a05:7300:e7a1:b0:386:a193:9afa with SMTP id 5a478bee46e88-38a9a346008mr9256704eec.11.1797820674397;
        Sun, 20 Dec 2026 18:37:54 -0800 (PST)
X-Received: by 2002:a05:7300:e7a1:b0:386:a193:9afa with SMTP id 5a478bee46e88-38a9a346008mr9256649eec.11.1797820673829;
        Sun, 20 Dec 2026 18:37:53 -0800 (PST)
Received: from [192.168.68.52] (n175-34-8-244.mrk21.qld.optusnet.com.au. [175.34.8.244])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394418sm19863210eec.27.2026.12.20.18.37.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 18:37:53 -0800 (PST)
Message-ID: <b53a3769-56be-4957-bcdc-506996197889@redhat.com>
Date: Mon, 21 Dec 2026 12:37:42 +1000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFCv1] mm/mglru: Remove protection on prefaulted folios
To: Barry Song <baohua@kernel.org>
Cc: linux-mm@kvack.org, david@kernel.org, liam@infradead.org,
 vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
 akpm@linux-foundation.org, kasong@tencent.com, qi.zheng@linux.dev,
 shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com,
 weixugc@google.com, baoquan.he@linux.dev, baolin.wang@linux.alibaba.com,
 peterx@redhat.com, fdeutsch@redhat.com, shan.gavin@gmail.com
References: <20261221010121.157247-1-gshan@redhat.com>
 <CAGsJ_4xgOPOL1YgCoLCHaNDydpchGx2J40fCz+aFw8_RCsXMkA@mail.gmail.com>
From: Gavin Shan <gshan@redhat.com>
In-Reply-To: <CAGsJ_4xgOPOL1YgCoLCHaNDydpchGx2J40fCz+aFw8_RCsXMkA@mail.gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: hvsUbSPRrXds4CrFANcGG6YyMSDmsuySVHq2gILRKuY_1797820675
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 98979C0004
X-Stat-Signature: sez5qrcqegfb7mgt47pqw6f9auhpohf7
X-Rspam-User:
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797820679-331235
X-HE-Meta: U2FsdGVkX19e+Npz44hN8S5AVCzyXZKvGgxhhAWAKfMuv9AOl+jOuIKpIxWYwxqw1Z6Qa3d3JfP93onjccs9Cjo7pt9YWMnDQzizZaDpHaedd5VL3/bOCHW2laU7GYK3QHljgdwQSdW+gv9kjIZyyI+GtAVIJ3vMLPUHtOGo4CjOud8SmSXpHEbazZxgxrD89Rb6a+M9Df1V57YzMI3WLqVtG5+9D26H60lAHH+qDOS5J4jUhKMHs6MRoSBj//MBDt4ytBwLKJj2xlBvavQJB/upUmObC1Fol0rW0It6rlfuQ0Wpzj0kAwGlE6+U+ItJZMwfgA+x6+9ccnajjmTx3Rds6ceVWCdwhG/vcCicJUxS2u8SqMYFoKciR6+ul9r7SupS9KJxzTBt8cK0khp22xOmDhGFGTUVEjYD2G8AxbEe4orNEolriab59G90eqwFVpn2cKQ6qtw/lw7ABLFZkSkEmX5Q3d7dYCT0SouP1pJcKuW390zYHDZPscr3pt4EK7Ybtfnimsuogi22ulQGAgQTV078w58Xw35EyhEBG+wYkWyjCm/hQwaz7eaND/DVpKry7zK85x3A4pFR/5NylS4MkzFqRI0A4lwgU2SfueEV7pua48lmlrOWyALQ5X2H1TSKZ+A+/UvAshowqP702mvm58twIfFoS/DruIqfWC1tnP4uVADdv9RXD8gVVv2QhEjfqQfjIRBrjeBKKkO1qJtVsVAjLhaUCTiB2gJYqCAWzyXFFFbPIuGTJw/8AjJdLAz96/3FyjcXXIDMFaflsY5X6SFuFRkR7Ef+vqVqWfT83ei4lRsKxqT+BcjuPCcHisae7R0J9pMNIFDkZhWc1DLlTiw0HGc6LzcLNr1Zj6nfbvuATmrGTLC2n3UpKYDoM8zNaMIs22VaLr2MCdNurOcirxvxLe8LPrPR6qK77yXEGqVXX9v8sEg/4iL8iZIH02An7nZcLdGfbFYCEgI
 nrL7iD7O
 nBdwuJqxAFHzXJS2nHd0Mx+N9SLpaAkq4hoj3+vttv29wLe415+wh6BJejg/hPllh1fxeAiCKYdYuGlku5hnxLjbtf9yvZhid4MznLQGggl8mzpSDAn7IsS+VLXvHiq5oF7puFh2x2yTtu2UbtBi3WJKNcG/3sfDCE+qyU1yMvE8sxcTjQCBbVav7A+yaJaJUplkJ8rlD7dVDozbTV0YNnWXWxl2nisPVAMneYHt15rrbP031VhIY/NCi+X4DJdkOyybsL84ynkHnnY0x7rRX1LajQu/yucD2fwa2okLRyJj7Iyz8w081p0urNGCSeaiyjFoWo41irBEX/JGxvQtxjSFibbiVAPWPf1C8HGpImgv5IXtyFKCZ8GiYhxfuHIEWSFKwEMMRPgKbP141UDTln6doG60M3qp2NWMNEYEWbwc7RS1W5FWpqpE7jbFnA7jN0bFaowJA38HTsylSR20NRA1En7kkBc0zni2NiFtEym2jcQOZJ6emeYUtkkoNikRvY9h+HtfN+42fRK87BsqjZx/8wmWinTmmtnls894CMDbkDPNQ1A+Y+zNIkCTnLQN9UPJlRkASdz41r9Y6poY8SYUTUgNWVZcuB137fZGrnw+yRNbmpQVRQSkFssLQPnqmKt2oli4amdoFhjHop7CjbT/b8xJ+VUGoZBQnEHRbHopUUTI0+ck/XYoYtszZ376+N5KaG6fQDdV9Tf0NUyEiRGRJknFUQBuWu+20aIOpND4APm7rhklmzeL8KewOk4mZuQtq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 11:22 AM, Barry Song wrote:
> On Mon, Dec 21, 2026 at 9:01 AM Gavin Shan <gshan@redhat.com> wrote:
>>
>> There is performance regression between linux v7.1-rc7 and v7.2-rc1 on the
>> workload, which compiles upstream linux kernel (v7.4-rc7) using 70 parallel
>> threads on NVidia's grace-hopper (arm64) machine. The workload is put into
>> a memory group whose memory capacity is limited to 4GB by 'memory.max'. The
>> commit 6cbdd9726fb5 ("mm/mglru: use folio_mark_accessed to replace
>> folio_set_active") is identified by the git-bisect. The 'time.sys' bumps from
>> 17m42s to 43m20s due to this commit, as the following statistics show.
>>
>> grace-hopper          prev(6cbdd9726fb5)  post(6cbdd9726fb5)
>> ============================================================
>> time.real                  1m42s           1m54s
>> time.user                 20m15s          20m23s
>> time.sys                  17m42s          43m20s
>> pgfault                   88,639163       86,123877
>> pgmajfault                14,122409       13,282367
>> pgscan                    79,976508       88,642151
>> pgactivate                19,406347       59,429531
>> pgdeactivate                   1973               0
>> pgrefill                  20,281314       73,771169
>> pgsteal                   39,485398       37,409181
>> pswpin                    16,405654       15,037986
>> pswpout                   27,364492       25,034661
>> workingset_refault_anon   16,684391       15,284005
>> workingset_refault_file    1,575057        1,789412
>> workingset_activate_anon   3,703734        1,172488
>> workingset_activate_file     375772           38907
>> workingset_restore_anon      802809        1,172488
>> workingset_restore_file      197765          360263
>> workingset_nodereclaim         7097           30323
>>
>> The above statistics are matching with the changes introduced by the commit
>> 6cbdd9726fb5 where all the prefaulted folios are tagged with PG_referenced
>> by folio_mark_accessed() in folio_add_lru(). This causes a true returned
>> from folio_check_references() in the reclaim path and it avoids them from
>> being reclaimed. Besides, the PG_workingset and PG_referenced has been
>> wrongly treated as being equal by the commit in lru_gen_folio_seq(). They
>> shouldn't be equal as extra accesses or references are needed to promote
>> PG_referenced to PG_workingset as we're doing in lru_gen_inc_refs() or
>> lru_gen_set_refs(). It means PG_workingset has much stronger syntax than
>> PG_referenced in the MGLRU design.
>>
>> Fix it by putting the prefaulted folio to the most inactive so that they
>> become eligible for reclaim from the beginning, unless they are really
>> active (hot) and promoted due to it. With this patch applied on top of
>> v7.4-rc7, the 'time.sys' drops from 31m09s to 15m26s on grace-hopper
>> (arm64) machine. No significant improvement of 'time.sys' on x86_64
>> machine from the similar workload (compiling x86_64 upstream kernel with
>> 60 parallel threads with 4GB memory limit) is observed.
>>
>>                            |---    x86_64     ---|  |--  grace-hopper   --|
>>                            v7.4-rc7   w/ the patch  v7.4-rc7   w/ the patch
>> ==========================================================================
>> time.real                  2m15s      2m17s         1m44s       1m30s
>> time.user                 46m29s     46m12s        20m43s      19m56s
>> time.sys                   5m39s      5m20s        31m09s      15m26s
>> pgfault                   69,862879  69,962103     86,337818   85,336517
>> pgmajfault                   879259   1,028847     13,219104   13,114315
>> pgscan                    12,269202  11,241585     86,592992   65,297162
>> pgactivate                 7,417443   2,684173     52,727864   18,494109
>> pgdeactivate                      0          0             0           0
>> pgrefill                  12,162582     560835     38,834787    8,387390
>> pgsteal                    5,890211   6,059571     37,967408   32,216680
>> pswpin                     1,099748   1,270668     15,062860   14,756183
>> pswpout                    3,366730   3,557115     24,863093   19,671482
>> workingset_refault_anon      761392     887002     15,306522   14,944730
>> workingset_refault_file      911354     910008      2,943197    2,004202
>> workingset_activate_anon     149325       7698      1,039350      324700
>> workingset_activate_file       9640      12457         46911       25996
>> workingset_restore_anon      149325       7698      1,039350      324700
>> workingset_restore_file       34005      46964        296825      180914
>> workingset_nodereclaim         3712       2176             0           0
>>
>> Fixes: 6cbdd9726fb5 ("mm/mglru: use folio_mark_accessed to replace folio_set_active")
>> Cc: stable@vger.kernel.org  # v7.2+
>> Signed-off-by: Gavin Shan <gshan@redhat.com>
>> ---
>> Hesitated to post it for review since the deliberate tagging the prefaulted
>> folios with PG_referenced is dropped by Kairui's (v9) MGLRU-FG series, which
>> is being merged to v7.5.rc1.
> 
> 
> Yep, that would be the case for 7.5-rc1. However, for older kernels,
> I think we still need your patch.
> 
> I made a couple of similar attempts [1][2], but your approach seems
> better to me.
> 
> [1] https://lore.kernel.org/all/20261016213115.70515-1-baohua@kernel.org/
> [2] https://lore.kernel.org/all/CAGsJ_4zY5PrYgbFvY96R+52Tftp_eVrMkSbf_-2b3Tw0r6FgBw@mail.gmail.com/
> 

Thanks for pointers, Barry. I wasn't aware of the attempts to address issues.
The logic added to lru_gen_folio_seq() and folio_add_lru() by commit 6cbdd9726fb5
("mm/mglru: use folio_mark_accessed to replace folio_set_active") has been reverted
by [PATCH v9 07/19] in Kairui's (v9) MRLRU-FG series [1], which is hard for
backporting to older kernel to address this performance regression issue. After
(v9) MGLRU-FG series is merged, this patch is nowhere to be applied. So I don't
know how this can be gracefully handled.

[1] https://lore.kernel.org/linux-mm/20261209-mglru-fg-v9-7-9a20fce0c70d@tencent.com/

Thanks,
Gavin

> 
>> ---
>>   include/linux/mm_inline.h |  4 ++--
>>   mm/folio.c                | 18 +++++++-----------
>>   2 files changed, 9 insertions(+), 13 deletions(-)
>>
>> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
>> index 71fa0596ff6f7..fd10b03a19e15 100644
>> --- a/include/linux/mm_inline.h
>> +++ b/include/linux/mm_inline.h
>> @@ -313,7 +313,7 @@ static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
>>           * +-----------------------------------+-----------------------------------+
>>           * | PG_active (set while isolated)    |                                   |
>>           * +-----------------+-----------------+-----------------+-----------------+
>> -        * |  PG_workingset  |  PG_referenced  |  PG_workingset  |  LRU_REFS_FLAGS |
>> +        * |  PG_workingset                    |  PG_workingset  |  LRU_REFS_FLAGS |
>>           * +-----------------------------------+-----------------------------------+
>>           * |<---------- MIN_NR_GENS ---------->|                                   |
>>           * |<---------------------------- MAX_NR_GENS ---------------------------->|
>> @@ -327,7 +327,7 @@ static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
>>                    (folio_test_dirty(folio) || folio_test_writeback(folio))))
>>                  gen = MIN_NR_GENS;
>>          else
>> -               gen = MAX_NR_GENS - (folio_test_workingset(folio) || folio_test_referenced(folio));
>> +               gen = MAX_NR_GENS - folio_test_workingset(folio);
>>
>>          return max(READ_ONCE(lrugen->max_seq) - gen + 1, READ_ONCE(lrugen->min_seq[type]));
>>   }
>> diff --git a/mm/folio.c b/mm/folio.c
>> index 7a3394e7c5dca..7d37ddaa32c27 100644
>> --- a/mm/folio.c
>> +++ b/mm/folio.c
>> @@ -501,19 +501,15 @@ void folio_add_lru(struct folio *folio)
>>          VM_BUG_ON_FOLIO(folio_test_lru(folio), folio);
>>
>>          /*
>> -        * For refaulted workingset folios, set PG_active so they
>> -        * can be added to active generations.
>> -        * For prefaulted file folios, folio_mark_accessed() sets
>> -        * PG_referenced so lru_gen_folio_seq() places them into
>> -        * the second oldest generation.
>> +        * For refaulted workingset folios, set PG_active so they will be
>> +        * added to the most active generation. For prefaulted folios, they
>> +        * will be added to the most inactive generation, waiting to be
>> +        * promoted if they're really active enough.
>>           */
>>          if (lru_gen_enabled() && !folio_test_unevictable(folio) &&
>> -           lru_gen_in_fault() && !(current->flags & PF_MEMALLOC)) {
>> -               if (folio_test_workingset(folio))
>> -                       folio_set_active(folio);
>> -               else if (!folio_test_referenced(folio))
>> -                       folio_mark_accessed(folio);
>> -       }
>> +           lru_gen_in_fault() && !(current->flags & PF_MEMALLOC) &&
>> +           folio_test_workingset(folio))
>> +               folio_set_active(folio);
>>
>>          folio_batch_add_and_move(folio, lru_add);
>>   }
>>
>> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
>> --
>> 2.56.1
>>
> 
> Thanks,
> Barry


