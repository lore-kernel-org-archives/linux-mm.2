Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC6FB606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 15:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=A+0IGXMv
Received: by kanga.kvack.org (Postfix)
	id BCEFA6B05B2; Wed, 30 Dec 2026 10:10:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B7F9F6B05B3; Wed, 30 Dec 2026 10:10:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A94C86B05B4; Wed, 30 Dec 2026 10:10:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 727AF6B05B2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:10:24 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E0E20A7B68
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:10:23 +0000 (UTC)
X-FDA: 85600985526.23.E9F7EB8
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	by imf16.hostedemail.com (Postfix) with ESMTP id 3B99218000D
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:10:22 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=asu.edu header.s=google header.b=A+0IGXMv;
	dmarc=pass (policy=none) header.from=asu.edu;
	spf=pass (imf16.hostedemail.com: domain of rahul.priolkar@asu.edu designates 74.125.82.177 as permitted sender) smtp.mailfrom=rahul.priolkar@asu.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798643422;
	b=W0D2G4CcicE4Wm85mu910ge3ZElE+IWZ/RksKPBnyp9e71E+sfmyqostisfxK2TrKQGHW+
	+mentARv7JkuzxFn+Do1cPP2vIvef+rB8EXPaFQh+8bPSPvj4cLLonL7i1hLrqeDVsS1QY
	lxiGoC19bjFNkP8uAJlMnZ57HBcBcKU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798643422;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=HbVXQSZ+R1usdFIaPK1+KrElm30/al9OoQ9pRJptxUE=;
	b=lVcnH2DLH/sfCMCJNStEkUVhpUNFzF/EEq4O6weH/Nxw8Px1si1Bvv66IfDuqoq2QjQzv5
	RFW2WDspvLVR8DZvLDEYK9a5RYf7s9vgR5xcuL1XfQa+y1qYfDRj7/b5gXdHssU6B5GdpW
	DlQr1gWNsvyBPWuGEoJLG6H/TWmT9+I=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=asu.edu header.s=google header.b=A+0IGXMv;
	dmarc=pass (policy=none) header.from=asu.edu;
	spf=pass (imf16.hostedemail.com: domain of rahul.priolkar@asu.edu designates 74.125.82.177 as permitted sender) smtp.mailfrom=rahul.priolkar@asu.edu
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bb5afa736so744512eec.1
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 07:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798643421; x=1799248221; darn=kvack.org;
        h=subject:cc:to:from:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HbVXQSZ+R1usdFIaPK1+KrElm30/al9OoQ9pRJptxUE=;
        b=A+0IGXMvT8S3tCn0q2jxdgP7Yt4aV5xagR6sL6ySrMvT+j8QcBrR+epdLH2CjtIONz
         JmJoM/pk2DM4uuYiaSZ8dJBtLTmUOH4+cEnJE1nVaSqTtjJNtLLXxl+3f5WXcQNDoLbC
         WkLC9L31VlQlhXa1hyVsjoRmGmnd5XmUhmroaR3AvCUKX24zLX/grLFBM0+kZwIMeToh
         1vugvpTvMQhG9M/gQoiVWwdmpHaP8lGi0w/ajEqzsvf2ZSu4CfU8ScJ6x10VdiposQjM
         GhRXiDWfkwIfgCaIULzmoEbTlIFf8RlbCjnVAYuYSC2RZN6q4iLDMsQS8AgN4XAwfFeE
         csnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643421; x=1799248221;
        h=subject:cc:to:from:date:message-id:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HbVXQSZ+R1usdFIaPK1+KrElm30/al9OoQ9pRJptxUE=;
        b=y5LJV7jlCAq8qj1Lnod5My9VcKLCHqQ1TVxOno/83D63ogVb46L6D0W68ixP1TAky4
         oEV5BB4pCs6Jg4y6V2UDPKTU5Yy/YXzQG+HC+8cuf2cCn/wqJWyeD7rPXo2EXMqFS7wo
         2A28vBwtg47s83gGJCFq4twQ1XJT5icuXgJS52EYrnxE5sBi+DawmLZHCrNWKoKrV88s
         zFN7YwkP8UaDEvHaHNmJMnkejbMZplcauSBlopAq8CKGe+WaO+wSE9HY/l0qjKgdV/0K
         W2SXk2PL+Q/yeF2CEF9xhncJGKMChLIIQSLQwFZ2J8id54QGdd7J4G2jaQmgz1p/o6WE
         YWhw==
X-Forwarded-Encrypted: i=1; AL+hErHQbhpDLgzMC3wgT7oqihbSEpTqXDzi65ES38gpCtXsNHdDIuvogM8t8kyFnGJ+D28ZPHoqfD3G1w==@kvack.org
X-Gm-Message-State: AB4q+uHgWUMUbsCD4j+U19Sh22Erm+6Vtr+jUG4oGPFXoh0yH59Wq13A
	Ib2KJoyq4mv+3JzDa+hxATGCtO3YRhweOxE8j0hN4Gmir05jWjHM9pWrHzI88Q4EPg==
X-Gm-Gg: AZFdTZe3gz5o6N2lsu0xEO4BflWiB7FxIqSPZJMEgzKYCztpx0wBiJ5aSl4/t0Qa8Za
	VHOcAoYyl1kgwi34+Tvb9VqlWxW/EljhWs1funPvNhXtSF4DlwEUm+F/QFJizXlA7u83jklLG9m
	F9LLnD23BRSjppLky/FX+chRhhzRkD2NpCu8A8NNaGjW2FsqFnmIwhPR/CjWQpR3tekZmPKRZmJ
	CcVN6Yl4MWkukXGW3P3Z6TXs64204GI1R3xRv3Tekj5X44cAETFa2uD9YSKGNs5XHseeblLsngi
	wm6ll+T21GRkruOZN1DqzlSogebzcDkxlDDXXwaatJtdkhPiOCPqYFI3bXt1OA/mSsvF8WXNpvk
	mdk2vYfu/TGN4SqMT5V4fl52AwdUcZoKDKtnT+MZtv8H/TujFTSf4niKuMCSkRopTXYvLlXXOk6
	I9X+iEsjr4ef3qoNa3WDS/yXMQqyFeK66kUNxeR2bvKsNvK0v2JQvrd6eRtrtQDM1vU4xRZQvML
	IKz05hiGbSqUDI6vlzdqiiWnLydp0/2XnIH/GiuVEtyUAcNhC6s4M2YwB460/+Pkml6ZWKGsvuT
	2Mm+bFQvJSmum0y1oWRdOtWlymywDQ==
X-Received: by 2002:a05:7301:1804:b0:381:6297:8f99 with SMTP id 5a478bee46e88-38b182a2445mr35082620eec.2.1798643420822;
        Wed, 30 Dec 2026 07:10:20 -0800 (PST)
Received: from 21-vm-dirty-bytes-ratio.eml ([2607:fb91:4185:7cd1:5f20:2b64:a0bc:3a59])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm49236268eec.21.2026.12.30.07.10.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:10:20 -0800 (PST)
Message-ID: <6b351edc.32522e37.a9a05.64ff@mx.google.com>
Date: Wed, 30 Dec 2026 07:10:20 -0800 (PST)
From: Rahul Priolkar <rahul.priolkar@asu.edu>
To: "Matthew Wilcox (Oracle)" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>,
 "Andrew Morton" <akpm@linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: [BUG] mm/page-writeback: dirty byte and ratio limits can both become zero
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: mrtiprh7pfzamoo5hxcnyu8ne7fawiqw
X-Rspamd-Queue-Id: 3B99218000D
X-HE-Tag: 1798643422-641247
X-HE-Meta: U2FsdGVkX1/NzMxIXWwuD6Pft0j+RX+DNeYwRDCw8kzPR8tvivhUPZpUeY/uuGBdmAVio3Rf3lIRfoWkL7Zw9KvYeu0ls58RMaFmP/0XJzJAZHseS8nedbJ7l71ryzqzEqAwhcAF+Ov6uB6JnYa0HE/37EqG64CleV4yPqRp5V+Aot8xe0LeHvxO3Cv+O2S/M+lkCJ0LCYF1+u7jYZcb7rm98hpqO/vAxdfLPaXtz5ws5prgdz50ohfWAjjKieOLpHxQikq3HaC2CClTI0PxWF5TzPA87Xkpm3MWTXUnPVEkngDPo5J/+DAxlfFjHZRbHeuhZgmG2dCp9//6Wqu5srryELXAvied+5maEw4UHqBAqUDZlUBh3GCvOda0RlLZBXR0+vue4FQolprlnY8BV7G+esZHNHoKnZMot/W+F5toqTRExkanyZ8SQoQliqbOge/Kx4Quf6nR0qVngVjgn6fdjUxBDNMbU2oN22/mlexRd4HBPw+2gONl1UTU7k2jmpUAHhHoI4rrDRmtGW96DF20axeega9IkoB1R5CGCG6Lw1k4qxbbMuUkMIXBUFFYV5tHqCy6qUb6nFfL6sxELBu2zIVCtkITtB6F2SWVPyWnwODrL+M1sKDrQ0Z4YeQjkA9oBfIoMGtBICaX8ivoCzKHL8ya3If6HZJaC6sB5B9p7Awwg2CxjXMT4ah9Muev1X3W4GguwIQw+6Q9Obo7g3KI93tnR6csQSBLSCLpFcH1Sr4h1HbRvDT9MFNs98nnTKSzdZ7a9E+fwrufVG1CAOXh3YmmWBJivJxII+GBhZx82aEdzi/LIL3UJ/BOP++GYQTdIqWtYm2gVVca/T+X9rztAzKc0wVtd/z6nARZeQZ6itD7g61bBeElakvTQO0SPP0M/0def3Qam5FNvw25ynfscMCTOHA600WwY1Tq6x7t2zhXiJ9JJPdWBST3Tfcb9fId/McD1S1y0qfLEL5
 8UurmAgc
 z3kXumNWcuaNHMhqJy0UTWWeYbuJg31wSB6/OA+39C6cY0Av8XA4x02Kez4N1qwFsfd2bbPzv29VL5waGm07uE6ciOy8HUe2NADSi2YwujoCZILCVtZrBRq8FM6yaSpJ0Ra+rNzXxl3BaBjcAFQMRF6d0Ih4O4oQ1QPrfnmPKmTQkfVlQ+5sDQe5R66N8B2WJqGEVJ7pJFkUpiMPsObJQJiNpJTUS36D6GlUYMGTsCxLFSTpNhlYtHTDS0A7L4kC2Nlv+Kd38vPC+cVXzePLUl41H/61U5onqt7WKmd6wgQ5zg2RHKVILw7YrL9WsVB2lByq7qprhCmS0e7P0LMw3cSmxuoxpXkJ5CXnKxi1h/3avETgH7X7u03eb4pG6nJo8OtP/BUyLWEtcaAUbmY/X1S8byjx0w64tlLyNtkTPuLXQnngA0mba1OvY7d3yENwCVdq3tjcITKAscoeQfyr9aMByvKwfz9YjM1ndbqAoew2UCibD0MVIUbVuUKfFTd6o6m1xwrSLYmoQXrU1rMIwNSxhQCEQ/CGXlSTezK1WPGTIitHgZopb+tOCqz4TibtyTcqd
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Hello,

We have identified a race in the vm.dirty_bytes and vm.dirty_ratio sysctls.
Concurrent writes by privileged writers to the two limits can leave both
at zero.

dirty_ratio_handler() stores the new vm_dirty_ratio and then sets
vm_dirty_bytes to zero, while dirty_bytes_handler() stores the new
vm_dirty_bytes and then sets vm_dirty_ratio to zero, with no lock
in either handler. If the two writes overlap, each handler can
zero the value the other handler has just stored, leaving both
fields at zero although both writes requested nonzero limits.
Readers such as domain_dirty_limits() then see both values as
zero. The dirty_background_bytes/dirty_background_ratio handlers
follow the same pattern.

  T1: write dirty_ratio            T2: write dirty_bytes
    |                                 |
    |-- dirty_ratio_handler()         |
    |   vm_dirty_ratio = R            |
    |                                 |
    |                                 |-- dirty_bytes_handler()
    |                                 |   vm_dirty_bytes = B
    |                                 |
    |-- vm_dirty_bytes = 0            |
    |                                 |
    |                                 |-- vm_dirty_ratio = 0

Both fields are left at zero.

We reproduced the issue on v7.4 (87b69755cfd3) using x86_64 KVM guests.
On v7.4, both fields were zero in 2,254 of 20,000 trials, and the derived
dirty threshold was zero in 3,310 trials. The background limits showed the
same behaviour: dirty_background_bytes and dirty_background_ratio were both
zero in 465 of 20,000 trials. None of this occurred with the writes
serialized.

[   73.902553][ T2149] BUG: KCSAN: data-race in dirty_bytes_handler / dirty_ratio_handler
[   73.902565][ T2149] 
[   73.902568][ T2149] read to 0xffffffff95a880b0 of 8 bytes by task 2148 on cpu 0:
[   73.902573][ T2149]  dirty_bytes_handler+0xa3/0x2a0
[   73.902582][ T2149]  proc_sys_call_handler+0x34f/0x580
[   73.902589][ T2149]  proc_sys_write+0x2c/0x40
[   73.902594][ T2149]  vfs_write+0x775/0x800
[   73.902601][ T2149]  ksys_write+0xe9/0x1b0
[   73.902607][ T2149]  __x64_sys_write+0x4a/0x60
[   73.902614][ T2149]  x64_sys_call+0x1565/0x2660
[   73.902621][ T2149]  do_syscall_64+0x171/0x590
[   73.902628][ T2149]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   73.902634][ T2149] 
[   73.902636][ T2149] write to 0xffffffff95a880b0 of 8 bytes by task 2149 on cpu 2:
[   73.902640][ T2149]  dirty_ratio_handler+0xd3/0x250
[   73.902648][ T2149]  proc_sys_call_handler+0x34f/0x580
[   73.902654][ T2149]  proc_sys_write+0x2c/0x40
[   73.902660][ T2149]  vfs_write+0x775/0x800
[   73.902666][ T2149]  ksys_write+0xe9/0x1b0
[   73.902673][ T2149]  __x64_sys_write+0x4a/0x60
[   73.902679][ T2149]  x64_sys_call+0x1565/0x2660
[   73.902686][ T2149]  do_syscall_64+0x171/0x590
[   73.902693][ T2149]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   73.902699][ T2149] 
[   73.902700][ T2149] Reported by Kernel Concurrency Sanitizer on:
[   73.902704][ T2149] CPU: 2 UID: 0 PID: 2149 Comm: sysctl-pair Not tainted 7.4.0 #1 PREEMPT(full) 
[   73.902711][ T2149] Hardware name: QEMU Ubuntu 26.04 PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014

The background pair shows the same race:

[   15.921828][ T5045] BUG: KCSAN: data-race in dirty_background_bytes_handler / dirty_background_ratio_handler
[   15.921840][ T5045] 
[   15.921842][ T5045] write to 0xffffffff95a880b8 of 8 bytes by task 5042 on cpu 0:
[   15.921847][ T5045]  dirty_background_ratio_handler+0x78/0xa0
[   15.921856][ T5045]  proc_sys_call_handler+0x34f/0x580
[   15.921863][ T5045]  proc_sys_write+0x2c/0x40
[   15.921868][ T5045]  vfs_write+0x775/0x800
[   15.921875][ T5045]  __x64_sys_pwrite64+0x137/0x190
[   15.921882][ T5045]  x64_sys_call+0x2490/0x2660
[   15.921889][ T5045]  do_syscall_64+0x171/0x590
[   15.921897][ T5045]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   15.921902][ T5045] 
[   15.921904][ T5045] read to 0xffffffff95a880b8 of 8 bytes by task 5045 on cpu 1:
[   15.921908][ T5045]  dirty_background_bytes_handler+0x38/0x120
[   15.921916][ T5045]  proc_sys_call_handler+0x34f/0x580
[   15.921921][ T5045]  proc_sys_write+0x2c/0x40
[   15.921926][ T5045]  vfs_write+0x775/0x800
[   15.921932][ T5045]  __x64_sys_pwrite64+0x137/0x190
[   15.921939][ T5045]  x64_sys_call+0x2490/0x2660
[   15.921945][ T5045]  do_syscall_64+0x171/0x590
[   15.921951][ T5045]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   15.921956][ T5045] 
[   15.921957][ T5045] value changed: 0x0000000004000000 -> 0x0000000000000000
[   15.921961][ T5045] 
[   15.921962][ T5045] Reported by Kernel Concurrency Sanitizer on:
[   15.921968][ T5045] CPU: 1 UID: 0 PID: 5045 Comm: dirty-backgroun Not tainted 7.4.0 #1 PREEMPT(full) 
[   15.921975][ T5045] Hardware name: QEMU Ubuntu 26.04 PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014

Could you please confirm these findings in the writeback limits?

Thank you,
Rahul Priolkar

