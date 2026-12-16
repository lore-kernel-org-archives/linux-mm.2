Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 59609606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 18:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WxcXj25/
Received: by kanga.kvack.org (Postfix)
	id F00F86B05D4; Wed, 16 Dec 2026 13:57:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED6A76B05D5; Wed, 16 Dec 2026 13:57:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E13F66B05D6; Wed, 16 Dec 2026 13:57:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 666AD6B05D4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:57:10 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id EE9ED160AEB
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:57:09 +0000 (UTC)
X-FDA: 85550753778.02.344BDE4
Received: from mta0.migadu.com (out-225.mta0.migadu.com [91.218.175.225])
	by imf05.hostedemail.com (Postfix) with ESMTP id 5A667100009
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:57:06 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="WxcXj25/";
	spf=pass (imf05.hostedemail.com: domain of jp.kobryn@linux.dev designates 91.218.175.225 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797447426;
	b=QqkZyLKaLJ6xnIy4LhOL7FCT1FCGrAItvVUiBD0AqdxdlNyWlXQIu6iC6JLZBW2xeEUmab
	l8TNpCNoEsyzrRmnvGa6bGSrma+ftCwWscy6WzojHf3nbdYezvJ3YiO91YNCRz4XdQPQtB
	dRoyvjm+UlXgWAzh/PY+PMs2XesmFFs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797447426;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ca+UOiGhcDCEuSWqPKYwumyCZqs+KnNlEocSrDCc7Us=;
	b=VI6+ETzXxpvrIcWgAz5IT60dRHX06hjMDFx4fTc/fB1bejFjioROelg/q2x5yVZMNKL9Jc
	wVC4ulI7tWFgzt5KwB/9226KFWQdug+X2rIBBGRbsOIovnv5+5/6EHqKuwk9dr0GAHmjOy
	4zx/9Dtk95RaW/1IowQ52iT3UE8Xt7U=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="WxcXj25/";
	spf=pass (imf05.hostedemail.com: domain of jp.kobryn@linux.dev designates 91.218.175.225 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=eMe4M/zsECeht3u4YWqjbcnX9Pxu2loOOGfvJMEfLvg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797447424; v=1; x=1798052224;
 b=WxcXj25/2073UTHrEjs+lAB5ptXHGfSwP75XLpkq3LCO4Yg6c/ZwhAGqAEsQpKoNIQIXycav
 LS0gUAYmWY1J8QlVtSMfO7ZSQ6l1MIC3N2ahJyXqM1dGBwaBdb1I1bb0ckkXpn05W4mqTdzJtok
 4mcc+2nj2ABoQIsWPMooArvc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 060422fa41b21b2d;
	Wed, 16 Dec 2026 18:57:03 +0000
X-Mizu-Trace-ID: 060422fa41b21b2d
X-Migadu-Flow: FLOW_OUT
Message-ID: <395d1d72-a90c-4719-ad31-7a3bd136e865@linux.dev>
Date: Wed, 16 Dec 2026 10:56:56 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v2 4/4] selftests/bpf: Test uprobes and fork()
 with busy mmap_lock
To: bot+bpf-ci@kernel.org, bpf@vger.kernel.org, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, oleg@redhat.com,
 peterz@infradead.org, ljs@kernel.org, jannh@google.com
Cc: alexei.starovoitov@gmail.com, eddyz87@gmail.com, memxor@gmail.com,
 mhiramat@kernel.org, jolsa@kernel.org, akpm@linux-foundation.org,
 liam@infradead.org, surenb@google.com, david@kernel.org, vbabka@kernel.org,
 hughd@google.com, kees@kernel.org, mingo@redhat.com, tglx@kernel.org,
 x86@kernel.org, gourry@gourry.net, martin.kelly@crowdstrike.com,
 andrey.grodzovsky@crowdstrike.com, linux-open-source@crowdstrike.com,
 linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 martin.lau@kernel.org, yonghong.song@linux.dev, mason@kernel.org,
 ihor.solodrai@linux.dev
References: <20261216034126.786115-5-jp.kobryn@linux.dev>
 <c1a3d948f48c2ec42be7d6660a154da9360b47d5ae63367659974878e086468a@mail.kernel.org>
Content-Language: en-US
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
In-Reply-To: <c1a3d948f48c2ec42be7d6660a154da9360b47d5ae63367659974878e086468a@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 5A667100009
X-Rspam-User:
X-Stat-Signature: khznd1a8bbj3t1cetx7i6mnpcjswwz1a
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797447426-294291
X-HE-Meta: U2FsdGVkX1/axQD9zMq8UV+0tLYYySJW4zqm3HRMbllJR1Db69Jto+bYZZ975welvsO2Lr7JHJFzFUBY/TZ8YUzU78G3Pc5O4/Slc9qRoqsbY13ZYw7zqmF7VNo/WJi4K5ab2ZnbeMuvX+gX8VtyOs9oUwNqky7Jf6D6w1H3YcRDEYnl29WzKhNGfLECFNS5h0d57wGmC1NMbqEeZFh9VR525sDCZXTn9LKcwgvdR49xKRh+WULhGUBrDIRFZgFfsxMxm3iCJfnKq5pWKz+99LHXMp2p/zMWSRbnpBcVVLD1BjBXot0w4AVfLIF2JUMXuauQqS3+kelDnb0ZafbExmimOLVdR7BY/wYByV55yAX7mm6yp9EGndGI1TbvMuMe0m4LZW3az+iOiko3A7zObW5MZwTXV7Dsow/vx+nxlrMNVJmyPQYVBGVr6B0xqs8Md/NwUTHFazMY//TYk1pGflDeUNALgFPk//cT3VAhG5kYVzC3HEvGJDDpn9z2NyKxdFmzODmE7XZFVWyG46Z2WAXc6Rv5/V0L2QHb4MZgPoB06wnmj3e6LrjYd839vlQqSczfNm00R38ZQbbb2HT5lL7B9fFb00t5F7fN8saIqAPdDJNjOLfw1pet4clAqnOkUVWoB8IoNefx6k6avTq6JF40k9koG8r5D4Ij7Cb0A0Rhc3tS/cBx+vcwkNbsHNbF1F6b1D5RY/7O6Z6GLqBkxmqZ2xMvF9t9oAxyDfBTA7a5ysDNGid0XtN/aYHKin3vODkfmz6QuOHo1aAQ8E+B2MQVZQbzZAOJ1Uso7PoGYRe1F6Mb086gykFyaqbSBIH0FgSrSfasvksnizrZ187ApgvUV4S29NPUlz9ZT33BpoCL2g0TQogGUG7dHUJ8i6qsNSwoAiOpdTSbOcn8DoklnQe+b8xrf9bWKaVjegtDwMa+H/SiT4NsqLqp8wDiLf/Cl9XNiqJ7UXLV2S/drxK
 4y1ApEMr
 cSYryrRBAw4ZtQuzcR1NIAZmV5Zud2LmmQ7/iic/Xsc21ydGsG1YWNkuSH5hoBm9vhzLuHIukc4+/X8o1WrqttLnftvKIFX4LKYHlW81CtttnfSUC0I3u+wzEUGv02xftw0a2SeCFwr1vpvOXjxNhZovedhLJbtToKBgpYn3SxXy0ek+3hoFtw7RRisZeD+W1j74IIFYfGTXnWRnz3f7B0LmbEXigkGxZh0JRwJ8EW9OczsRsYg3j7bxzUkyt1FIR+xapT0LTl/Pjvca8sSvhjd/c8SHtmU05Nsy3YiBbScyFi8WYMpr38r5iW3QGx20ZZDCNScIPsVJ3jvECD4qWnqEGfIe/959ShSxWm1oZZOQ7Psg0nJ+d/2yq1ltL1+Cv65CUt/Lg+p7zFchCo2Y3EetKmqsockd1r4yuWcBcU4DbMpjyVNftzTstOd7U72Ag9cavduNO+eptXFRAGYI6kusi8HM8C2s6K8XfBnr2sUX6JyM5hTn6vREs7ipSUWYdPmajNsA+M48Oy6fYK1WU5V7xF7EAxhOklO8T5zsQXgb7lxkN1QxPLhDon6v7eexv8wyseiIDsAxQUzMykFLhyFdjwPXI0g9jc6W4JQEksiMc/HP9ujVgD723cAJUgV01NI6N5R1kOtGxKPb5zY9uJh62OKAXR//71jxptS3bwOAMFNE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 8:27 PM, bot+bpf-ci@kernel.org wrote:
>> selftests/bpf: Test uprobes and fork() with busy mmap_lock
> 
> TL;DR: Test issue: the fork_inherit subtest may deadlock, freezing fork()
> system-wide, on kernels without the dup_mmap_sem fix, and rarely on fixed
> ones, instead of failing cleanly.
> 
>> diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_busy_mm.c b/tools/testing/selftests/bpf/prog_tests/uprobe_busy_mm.c
>> new file mode 100644
>> index 000000000000..b82f80d17e99
>> --- /dev/null
>> +++ b/tools/testing/selftests/bpf/prog_tests/uprobe_busy_mm.c
> 
> [ ... ]
> 
>> +static void test_fork_inherit(struct uprobe_busy_mm *skel)
>> +{
> 
> [ ... ]
> 
>> +	detacher = fork();
>> +	if (detacher == 0) {
>> +		struct uffd_msg msg;
>> +
>> +		struct pollfd pfd = {
>> +			.fd = uffd,
>> +			.events = POLLIN
>> +		};
>> +
>> +		/* Wait for fork() to stop at UFFD_EVENT_FORK. */
>> +		poll(&pfd, 1, TIMEOUT_NS / 1000000);
>> +		bpf_link__destroy(link);
>> +		/* Resume fork(). */
>> +		_exit(read(uffd, &msg, sizeof(msg)) != sizeof(msg));
>> +	}
> 
> [ ... ]
> 
>> +	child = fork();
>> +	if (child == 0) {
>> +		uprobe_busy_mm_func();
>> +		_exit(0);
>> +	}
> 
> On a kernel that does not have 2df4875c5ca8 ("uprobes: Replace
> dup_mmap_sem with per-file synchronization"), for example an older kernel
> or one with that commit reverted, can this subtest deadlock instead of
> failing?
> 
> The parent's fork() runs dup_mm(), which takes percpu_down_read(&dup_mmap_sem)
> via uprobe_start_dup_mmap().  Before the old dup_mm() reaches
> uprobe_end_dup_mmap(), dup_mmap() ends in dup_userfaultfd_complete(), which
> sleeps in userfaultfd_event_wait_completion() until the UFFD_EVENT_FORK
> message is read.
> 
> Only the detacher reads it, and it first calls bpf_link__destroy(link):
> 
> bpf_link__destroy()
>   bpf_uprobe_multi_link_release()
>     uprobe_unregister_nosync()
>       register_for_each_vma()
>         percpu_down_write(&dup_mmap_sem)
> 
> That waits uninterruptibly for the parent's read hold, so the
> read(uffd, &msg, sizeof(msg)) that would resume fork() is never reached.
> 
> The pending writer also blocks every later fork() on the machine in
> percpu_down_read().  The test_progs watchdog sends SIGSEGV to the main
> thread on WD_KILL, but main() installs crash_handler for SIGSEGV, and the
> TASK_KILLABLE wait in userfaultfd_event_wait_completion() is not woken.
> The run hangs until something sends SIGKILL to test_progs.
> 
> The same structure can also hang on a fixed kernel in an unlikely case.
> If the detacher's poll() times out before the fork event is queued, its
> read() returns EAGAIN and it exits.  The parent's uffd keeps the context
> alive, so the later fork() waits forever.
> 
> The fork_not_blocked and attach_not_blocked subtests fail cleanly when the
> behaviour is wrong.  Should fork_inherit also resume fork() regardless of
> what the detach does?  For example, the detacher could run
> bpf_link__destroy() in a thread and read the uffd message after a bounded
> wait, so that an unfixed kernel gives a failed assertion rather than a
> system-wide fork() freeze.

Makes sense. I'll adjust so calling destroy can't block the path that
allows fork() to be resumed.

