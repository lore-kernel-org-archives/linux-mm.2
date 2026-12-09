Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B3DB606A697
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eqEdsh/a
Received: by kanga.kvack.org (Postfix)
	id AADD16B05B6; Wed,  9 Dec 2026 11:24:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A84C06B05B7; Wed,  9 Dec 2026 11:24:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 99B606B05B8; Wed,  9 Dec 2026 11:24:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1F8926B05B6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:24:30 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A698780470
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:24:29 +0000 (UTC)
X-FDA: 85524967458.20.973F329
Received: from mta0.migadu.com (out-246.mta0.migadu.com [91.218.175.246])
	by imf23.hostedemail.com (Postfix) with ESMTP id 93D6614000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:24:27 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="eqEdsh/a";
	spf=pass (imf23.hostedemail.com: domain of bradley.morgan@linux.dev designates 91.218.175.246 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796833468;
	b=ViG1ZnUbIL3uYEdERonBR6ivwYMXIuCAYX1SpC0FEui38oQdKbhw1SJrrNz0mm9wtxqj3r
	VnqFnSZzPN7aZ5pbWGra7n0aIrAA7fAQ9N1avR97+n7eqOO7B17F2mUFfjNecdvCBr1C9m
	E8T0FjqUacYxcL1TfWgTmwn5ZQbruIY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796833468;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=6d3HaRnIh9mSOXegvmDl0hUdMe5NkZFXMpFF3oSH0Jc=;
	b=7ROUxUlfd9zagQGuC0EjYwzz936fjFlyay1UBszEDbFrqGdMe4z0CLCBE2p7qqh7vHxHJ0
	5XPPEt+hsE7AyrEYRFypsS+MHV2T+QBrosbfg2bsDNZjSJiRGPbtxwmvu2ifs9AUn315KS
	g8ldjZUit1VMv1mKLDs8junU3KSj95U=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="eqEdsh/a";
	spf=pass (imf23.hostedemail.com: domain of bradley.morgan@linux.dev designates 91.218.175.246 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Hm37L+sCKUIM9q3sLI8rfzCMQBxDhqiaI0SBUtBEvSg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796833465; v=1; x=1797438265;
 b=eqEdsh/awkoClkWVaYCmcCOoKnrgZreBO1+qRpRbYGIuyKggulGSLJUfolqWhdhRACNblB/l
 1BbgqRaqo3ZYPtpxsZ0s2622Cr5S+Mcj56zIrQisiYvhyw15IIVEkuBd3GyRSE2ou2zCBlOHVb5
 ws/RXKTZPJ1bb1JUPzFrJl+A=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id e44b3c2f1472ac1b;
	Wed, 09 Dec 2026 16:24:25 +0000
X-Mizu-Trace-ID: e44b3c2f1472ac1b
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: akpm@linux-foundation.org
Cc: linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	balbirs@nvidia.com,
	bsingharora@gmail.com,
	oleg@redhat.com,
	cyyzero16@gmail.com,
	thomas.orgis@uni-hamburg.de,
	shuah@kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH 0/3] taskstats: complete TGID accounting and a lifetime task counter, v18
Date: Wed,  9 Dec 2026 16:24:20 +0000
Message-ID: <20261209162423.843454-1-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8y7fuzckzkhbbmxewsjin17bh7x5q4sf
X-Rspam-User:
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 93D6614000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1796833467-154334
X-HE-Meta: U2FsdGVkX1/3R5DhUAf+l3V8e68K2HwzUVMPMty0LZhtPr0vvO3kPcmiJfcfZMa+dQfLjKZTkWR/nwQPwfjIAqOyQ+omsBfvKDw5PYi0vxe+xvLb+xoZEDT9YirPM4aNv9uSlVC85L1n9q5h7F1sh9NxiSALuSlkXPNzyeIxYDg5z8J6faRreviFcg+YdfU9MY1EbA37ZMU65TOpHBiaj9yb+3GgcZpj+8jVCs3fd0apvTygSyqMX+GJA8vdfNRt6RFQV/cik1m4nADNeYF3hf4qS1Io16d6xM1K0OB6vMlDJyE51SiYYAm3N+BZHtelALuSDXP6Rp7lV49SutI7rsiiUZdJUHmy/yjeSZBd2zvtV7aElJnj5ajt6rWnJP0s5o7J7BshECc41Q8n44ZPFP6Rka8SzTsHCOR6SzRwEPhT199yLN2bxjA1iFuVLK8EYsMmD8FQ6YaSHGbYYH9iHAYQblJv1LBQlCiN6cmvrwcGAigO5mh7E87RjV+PZ8cDFKKZ3lgfL7qxmWaMz485J8FmwG9PlVR7LgG0zaJAJzOBg6240KPs7M3/Pvj1bYrQsdIxeJksGc1ztTwI/iUGSUYZpjVdz8sybI3lCBcoLH4xDP4xsGVb/y9p4Fy6AJLwkBBirxiDjxH9QrRdk2Be6tQ4I89+P7KwqkL1b5oqZu7AhLywDD8wlsRnsTkuSpgmCGeUWwIy2VBkXC53sdxwdGJpaoj96oKaPgA7hQZHsDHXxnPjmWZjCqj0UpXK+jSTrUFs7Zn7esKTVN9pAYFZPlBSsE3/msXsO9iOXH2H8Y98hVSjp1WJL5KNVMNHPJ3Gd+8z0z9BsfUBZLqYZu+zKGhG16psDXc+fWLyetmDXpgpsUl7vaak3Sfw47r+Jp+MiwUUJSGhEawm3IDE/ZjDhz+b8BV78Si17XBQL/b4nXnoxZ/TY16iuR/mcF7rNhtAYeWyZ+zVwiz6vz4iytB
 PLrAUPoZ
 sPc1E8YZ7h1UPqMdWOGl5s0dETIRoRZePsPqJrfIzCy8D2QCY3G3Bpnscn/OAKSyk7ObApDJZArtcLiTNy4sIMfolnFBW95VAU1su5WrKEGy9osigsVd1tUqXmSxYH1vLfIYQzv0vN8vzsZEBfMxFED6PJvPmgvP7sfUj0OuNHeea0eJN7z6t07P1Cp1etKewT3uj4VjOtIiZHL3fuLYH2c1M8nDf19f3ulimUBPo2iqyyq/TAZXxo3DcvumLl03TqndSy1RSvv5l0q0eH65iC0rUeYUql/fTBGl5JnOnuhIclcHZ/lwYE+b6a3W7UcQC4IA4rkGXNG8g6273V2dRXlwpFx3kptzhen0ijXBK0rrcaDB4Wo89Kz1T0BOKjQPY5kIEdYngiQtRG0SoXOIGL6NHXeuFDXEDkNqPWzSsNy7h8uVAw21nN+cxBL7htG5SIO5d5BYPktKbgW/JXvPlTsGFK2I31+NDaY84qb2DU0hnfJcmkofFCyRQdxym3NirfXgaTigG+p3qDtc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

So this is a RFC, not a PATCH series yet. Dont apply it as is.
The semantics are the bit I need shooting down first, before
this becomes a real series.

It picks up the March thread from Thomas Orgis and Yiyang Chen.
Thomas wants a counter for total tasks over the group lifetime,
plus the missing fields filled, so he can get per process CPU,
memory and IO from TGID exit datasets alone instead of counting
every thread himself. Yiyang said in March that his retention
patch only covered ac_etime, ac_utime, ac_stime, nvcsw, nivcsw
and delay accounting, and adding the other fields makes sense as
a follow up, with a minor refactor to reuse the PID accounting
code.

Link: https://lkml.indiana.edu/2603.3/10973.html
Link: https://lkml.indiana.edu/2603.3/13249.html

You would be wondering why the TGID record is still thin. Right
now, in torvalds HEAD at b83b037f934ea2bca81cc159e11e6814bb435ac7,
tgid_stats_add_task() only accumulates delay accounting plus
ac_etime, ac_utime, ac_stime, nvcsw and nivcsw. The PID path fills
a lot more through bacct_add_tsk() and xacct_add_tsk() and
exe_add_tsk(), and none of that reaches the TGID record. So a TGID
query or exit notification still has zero in ac_minflt, ac_majflt,
coremem, virtmem, the highwater marks, the read and write stats,
and ac_exe_dev and ac_exe_inode. TASKSTATS_VERSION is 17, and
there is no lifetime counter field anywhere in struct taskstats.
Thats the gap, or something.

Patch 1 adds __u64 ac_tgid_tasks at the end of struct taskstats
and bumps TASKSTATS_VERSION to 18, in include/uapi/linux/taskstats.h
and in the tools copy, which is identical to it. Patch 2 fills
the missing fields in tgid_stats_add_task(). Patch 3 extends the
selftest in tools/testing/selftests/acct/ to pin the new fields
down, version, counter, and group walltime, on top of the existing
CPU non regression check.

The semantics, so you can shoot them down now. Counter counts
threads ever created in the group, not threads exited. That is
what Thomas asked for, and it is the number that lets him get
tasks per process from a TGID exit dataset alone. Highwater is a
max across the group, a sum would be nonsense here, and it
matches how the 2007 code treated it. Coremem, virtmem and the
IO stats are sums, same as the PID path does per task. Exe dev
and inode come from the group leader, that is the process binary,
and it is the only exe a thread group has. Group walltime in
ac_tgetime is set from the group leader, not summed, every thread
in the group shares the same leader so the value is the same
whichever thread sets it.

One thing I cant work out, and id rather ask than guess. The exe
and highwater reads use get_task_mm() and get_task_exe_file()
under the siglock in fill_tgid_exit() and under the sighand lock
in fill_stats_for_tgid(). The mm is still alive at both points,
taskstats runs before exit_mm() in do_exit(), and the exe file
ref is held by the mm, so neither put should be the last one.
But is that safe enough under those locks, or does the capture
need a different point? If it needs to move, say so and I will
move it.

I left the identity fields out on purpose, so the series stays
small. ac_uid, ac_gid, ac_pid, ac_ppid, ac_comm, ac_btime and the
scaled delay max and min handling are not touched here. The delay
max and min assignment in delayacct_add_tsk() is already being
looked at separately. If you want any of the identity fields in
the TGID record too, tell me and I will add them.

If this shape is ok I will send it as a PATCH series with the
selftest first. If the counter should count something else, or
the highwater should work differently, say so now and I will
rework it before any code goes out as a PATCH.

Thanks,
Bradley Morgan <bradley.morgan@linux.dev>

Bradley Morgan (3):
  taskstats: add TGID lifetime task counter, version 18
  taskstats: fill missing fields in TGID accounting
  selftests/acct: cover TGID v18 fields in the retention test

 include/uapi/linux/taskstats.h
 tools/include/uapi/linux/taskstats.h
 include/linux/tsacct_kern.h
 kernel/taskstats.c
 kernel/tsacct.c
 tools/testing/selftests/acct/taskstats_fill_stats_tgid.c

