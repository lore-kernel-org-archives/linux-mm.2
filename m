Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2E451606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zLG1ewI/
Received: by kanga.kvack.org (Postfix)
	id 434B06B05E0; Wed,  9 Dec 2026 20:02:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3E4AD6B05E1; Wed,  9 Dec 2026 20:02:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2AC4A6B05E2; Wed,  9 Dec 2026 20:02:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 00B046B05E0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:02:01 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6912C1205EB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:02:01 +0000 (UTC)
X-FDA: 85526271642.09.1059BC7
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	by imf07.hostedemail.com (Postfix) with ESMTP id 9B05740014
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:01:59 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="zLG1ewI/";
	spf=pass (imf07.hostedemail.com: domain of studyjinhuang@gmail.com designates 74.125.82.175 as permitted sender) smtp.mailfrom=studyjinhuang@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796864519;
	b=dKzNdfRagsU46dH82YmzN8lh/wZwjDtTTwbciwvLHpjrmdiUNCxmo53O+C+LK+N18SF5Bu
	mtkCC35iNk13uwtwwAAxSBbU665BEC33R/lGfPkHA5/ruC9Ev5S+17+BQ+kxVgv7VcSgpF
	Xkr/UgjPmMw3eUhUMk8o/M2RNOzBt6U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796864519;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=6BlWQlrExd2OhH+F1qYk7ivALHZ6TpKhE79ha+QyKLY=;
	b=uvtWXTV9jhQWIIm3Rk+lIMteYawVPPbvjdjOlwrcYDPvnd4nikGD6USrXBGLnLukJqLmy4
	c+sPu28YkGJD5w/ogSfLSew9j4jCN4/blEsfETcpH80jtGkmSOsV3wD5JelgsXGb65O0ux
	LVJ9UE8njPB+2Q7xgct6uRfP9BeMwCs=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="zLG1ewI/";
	spf=pass (imf07.hostedemail.com: domain of studyjinhuang@gmail.com designates 74.125.82.175 as permitted sender) smtp.mailfrom=studyjinhuang@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386d1859e1cso378654eec.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 17:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796864518; x=1797469318; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6BlWQlrExd2OhH+F1qYk7ivALHZ6TpKhE79ha+QyKLY=;
        b=zLG1ewI/p1E5lUJ0o5bqHkARg/WjOf3t77EHddAmEam5GPeHJvovUUWiMjePS94p9C
         w3yqXyvyahQKztDsunAlNi/EkiROBiz+A5kWE0ACTTqc/eRrlSZFip4ilH1YAC57bmys
         Iw++FS0/4gu8Itz/oSgaCfzpp8K3xeuimZnNGNT+fnUQ3Qc7x5vOBTHxONJMDT5+8LLI
         jGITHRdA4h1rPj/XJzUy6aLwu3cVVauMSLDhSxTMsTgGbFI0FjAjPh5jYUip2m7O8Mc+
         WFWCzEbQGv8iYKlcznEJPMDIYLcyAbW1CMdz7Ofqjs++Nv7jHj2i+7aeqCsw/Qt9FJHW
         d5cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864518; x=1797469318;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6BlWQlrExd2OhH+F1qYk7ivALHZ6TpKhE79ha+QyKLY=;
        b=s3cvlAivEJHU3H9bcRvC12clYuuBM3aOrJLJszyrCqFeNKHssK3OxqB+1d9wUW5Af/
         e4ZyG1lWCrv7T1mNjGl+LMWOmy+zf/IpATwVhuqGFW3am8xR0/0Ry8CKdMY0u+MxSkvk
         7j0Xt4Axlq2LKMjCfVQKVwM1Vb/g6BM3l/yQ4dyCjZPr+PD/BkXbsIA/9ONVdNGO4b4T
         6e9Dn+apsMVW+7K8B6YV/JU1jrqEVhVTFC8vGfJpmfTnw3Wvz9lSeFKB551u2idHkxbZ
         O8XlIg7wp+KV2fQEpw0o5gENFysnDybsac4QHErzM26AzoNSn45ZbEZdpuknLI88gLhF
         +P8w==
X-Forwarded-Encrypted: i=1; AL+hErFPWGmVdYONTHO3d+tsB3yhyLjeFf4kiJ+/ZF3/aAjxb2WU1usUnh1pz1RFrV8Pn0OotdpECKKHiA==@kvack.org
X-Gm-Message-State: AB4q+uEWPtuaPA4Ro6bW+wkp2lWFB9AS+P4SAX5UikETm1Af/Kwg2RmC
	mm07seujoi3Iba9fz/u4hRzgGQrpeSrL5VZOsyveZlLCU3d8g6t1QSAH
X-Gm-Gg: AZFdTZdPoEyhSLlBvI48KThcE6qv9qG9POePDt3vMsbocXDX9j5TQmV2geGI0QrXoQI
	cHsJwDWEfQ+DRtSRC+00uJbGELj87euFGgz2nEfliqf037F9HLS0ua8DRrayXK8gT5ctJnWmsUj
	Ds6VXSP2yLu/yoRAxBI++PPh0ZBo9Ywlc4GRA/8wCPRDySzmmwC8/eRH4hWg4VYOUm2alRx3I6k
	zOGdZ7lAJOCuKXXTq/WlFqlsSvon8G7zMJlYOFsYkgxtqtJ48W6wDsmJWmdTejzhhR3y38XQ7St
	X+Ag03xzbSXdE/qrK0U9ovF0Bo6MOL45/9zanleYXITt2i4QEWof1exZJKPOzwLWQJgzPFTWEeZ
	FvpCYlpEpFiTe7RH12Fj4ODvgOpIv2jkKJBfq7fys6EuWiYww8P/GBJICwN9WxXnyS9uiImFjWF
	gwGJw1oSCdiQwOETbok+DUZnD9gfyOijeEvvO40mq6cCbhkpcHDH1hrMwaY4YmWfWvYPimb7AU2
	e1GUQs8qDWjqTOhnQgule6i7UpyTTCL86T0ex7r0fejL1iJr07tih3PcY6U/5+kCXRBnEItpY7p
	DW1EDH8kwLCQQzhnG3/o/6xRPsj8o+Wi2s6IdES/W2tvgNb9hQbIcaIMrhSDNuDXdz8=
X-Received: by 2002:a05:7300:7fa6:b0:387:632e:ab64 with SMTP id 5a478bee46e88-389ccb3fcdbmr1825476eec.13.1796864518073;
        Wed, 09 Dec 2026 17:01:58 -0800 (PST)
Received: from jin-INTEL.cs.utah.edu ([155.98.68.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm26748796eec.3.2026.12.09.17.01.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:01:57 -0800 (PST)
From: Jin Huang <studyjinhuang@gmail.com>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Jin Huang <studyjinhuang@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] selftests: cgroup: fix pipe fd leak in test_memcg_sock()
Date: Wed,  9 Dec 2026 18:01:25 -0700
Message-ID: <20261210010125.723547-1-studyjinhuang@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 9B05740014
X-Rspamd-Server: rspam03
X-Stat-Signature: ki8w68ho4utbj87smc3ef1931a9xzj8n
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796864519-102083
X-HE-Meta: U2FsdGVkX19LVxW430p1UdpzV5Ibj5h5nOxFA6HaZA3H0RC0AQ0dOACWopIdab26BsIebLxidkm2iiTTm3bYn63hIXrvvUdq2hr0TtysK5b1Yy3S6l/YAmHz7nReHrtUITN4RwVk+PBbmXEDvZhYbSh8ChdacgicTX6h0RdDN/loAHb444eGaYSOQclIK2R5MGG3BOZxA6cgS2upMWoMSx13VJba/2nRfm+nSUHVuXOEXa2VUz9tPCzjT4aUyigUL1i5J2HkfiO+0wg4q8zhWqM3sVYvpIgWs6ulZQc0+dvATQmVfmViysgXGb9TWVZ1YD6j5fvEDxPyU6RQvFvv0Y5CYNJBOmRuFj8yXT7NelNocRuZ7og5iR9913g52S8KQQd13NWtqVdBJkCkSPFFDnEEi36lYPCmZJ0ngtNmj0IsMl0s0TmodhwVcbkhY/wBEYdTQPhc8hL8iro42oRlIVqDFeW5M6Q8UAt4zRDcbPEl7zOadmh0c98YHm2Cv2cqmCOJoNVFKmZbfDG5AyNh5L4Es03jfq9Y+FmoRhSeW+rUBkcgir3rqSnm0hhQX6rds7KPVU69Q5kffSPHVLzM/SW4nfhHl9sS/TvIKTQ1XWVjOmvVCy29p3jr5jDcPIMVQUmyt8uS5s52GOthAu8rUN8S6m2yGlSk51M0hF7mMCiyI6mV0kCAgnF7YwoLU3Ww3V1WS9jHfNiupAlrvL+/V6hMTJn0OHOQ4gYEj/y0eluou/6r2HXHBjHhnmJrfCtx3/QhKor74u+b9f2YMOjixNSlMEQS7FwmdoRYdTGG/Zfvf1NGZyle5thUIBd399T+KsPqhtyliLQzlHl7JZQt+tUzRLMCkrKKwkm569b8f6fivhetHoeReaV0iXNtY+DqZJjX1Ltpi648mDemu5F5WqkOQDpwcT7ezeo//kWTHPEJXsfdVJUPcnbOjybwgtTOixxaSCvb3Jt2qzqVaZ9
 vokYmpI9
 yFO3A28SH5RoET6hYy6l/W/DBtGtI2ZDvoEl7O8Zq66Ybage6NuL9SuRi/5gERnHTU8ZRmazjy3+G8a0+WY/f2qap+pLr8HKyLP9k8Lj1eZ+eBDZArR+Epn3D8hLFlPB9VqLHhP34kJB3KvBsGFFAIKALwyCXtqG592khXXDkWyotpUgOOpIHUtpd0MPv1dOvpQmaL1EwXzMBDrd2z33uTyig1OK2QsGVbGzaF1ZhhTrvAXVYOCJ98hLSOYTWze7HK4BzfBpALnQzMrbCwihA2Ec/vAtSzR+SsdS5CWVd54dAYeu1FefAWI/gcQLRADQ4WIjNOENfoAEGul8UJc6ll2619nj7QZxOIGAs2xBqxrBe3ic2c7R16YW09LPH4IotCNnjdKKJA8fJ6VlXGyHF2PjlXIyLMqu/Lw9tKS9f2xdh3OYG13LzNuLjR/XoUTweVkODLy02M8bdrVFoRI+RONsxSAYqFXl/R0LShk/FhV2rCuRqxBeMXCU8s22g2tpCs2HDoRLpPLe3idJGJSU/3mLf3WdqzLZAjEAh3Kkbyl++4e1mRoLYOWikdh32/eGaMyMR/2xf1XrLhUKXs2hMac0LUW2rtBmomwcj5PmickFLFRAFbL3FLVOPmHUYEKkwGGXXDc63giNv5CncED+pngAv8ItSTOGegwyhKsEaU6RGNP4/FY3fo1NLZXfbsAHYaU6+MnXwaluQWGwa5qhLOkPZ+9NrF8JPE/zv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

test_memcg_sock() creates a pipe for each tcp_server child it starts,
through which the child reports whether it could set up its listening
socket. Two error paths jump to cleanup without closing that pipe:

- if cg_run_nowait() fails, both ends of the pipe are leaked;
- if the report cannot be read, e.g. because the child exited or was
  killed before writing it, the read end is leaked.

The leaked fds stay open until test_memcontrol exits.

Close the remaining pipe ends on both error paths.

Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-fe34da2e-65ed-4efa-8c39-30afefad3e4b
Cc: stable@vger.kernel.org
Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
---

Tested on x86_64 (7.0.0-43-generic host kernel) by running
test_memcg_sock() from the unmodified test_memcontrol.c with a non-root
cgroup as its root and comparing /proc/self/fd before and after it:

- with pids.max=0 on that cgroup, clone3() fails with EAGAIN: both ends
  of the pipe were left open without this patch, none with it;
- with a 512 KiB stack limit, tcp_server() segfaults on its 1 MiB stack
  buffer before reporting: the read end was left open without this
  patch, none with it.

An LD_PRELOAD fault injector forcing every other exit of the bind()
retry loop showed no leaked fds and unchanged PASS/FAIL/SKIP results,
and test_memcontrol tests 1-14 pass (the inotify tests after them block
on this host kernel independently of this change).

This is independent of "selftests: cgroup: fix unreaped tcp_server
child in test_memcg_sock()" [1], which touches the same function; the
two patches apply in either order with the same result.

[1] https://lore.kernel.org/20261209225026.714127-1-studyjinhuang@gmail.com

Tool use: the analysis of the report, the fix, this changelog and the
tests above were done with an AI coding assistant (Claude Opus 5.5 in
Claude Code).

 tools/testing/selftests/cgroup/test_memcontrol.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index bb673012dcf0..c0dc41cb8cdf 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1444,12 +1444,17 @@ static int test_memcg_sock(const char *root)
 		port = args.port = 1000 + rand() % 60000;
 
 		pid = cg_run_nowait(memcg, tcp_server, &args);
-		if (pid < 0)
+		if (pid < 0) {
+			close(args.ctl[0]);
+			close(args.ctl[1]);
 			goto cleanup;
+		}
 
 		close(args.ctl[1]);
-		if (read(args.ctl[0], &err, sizeof(err)) != sizeof(err))
+		if (read(args.ctl[0], &err, sizeof(err)) != sizeof(err)) {
+			close(args.ctl[0]);
 			goto cleanup;
+		}
 		close(args.ctl[0]);
 
 		/* Skip if address family not supported by protocol */

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.43.0


