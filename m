Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C02B8606A333
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 13:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDqTbPri
Received: by kanga.kvack.org (Postfix)
	id E3ADA6B05BC; Sat,  5 Dec 2026 08:13:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC41E6B05BD; Sat,  5 Dec 2026 08:13:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CB34E6B05BE; Sat,  5 Dec 2026 08:13:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5FBF46B05BC
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:13:05 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id DA621A0540
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:13:04 +0000 (UTC)
X-FDA: 85509969888.27.117F01D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id E1E5140009
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:13:02 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fDqTbPri;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796476383;
	b=wrQZWDlgwOe3Q3Mc+FIAcWkUu7G1EOqRJdXnND3LNPSAKCuOsgdBnUyY6Ci4/7YVw1xTN9
	lSVhxR0qTEUiDfG5SfZCsaFb0P+qepdkd0VdKJ46Ha3RactuDx6VK4qaNCPXuHCqFYX61/
	HnPbY/GI3iwTkF+kPp2+DSCLFpqnSCg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796476383;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PBTJcx05IGeq1HdMkbOeXs9pkseP+q777aVGoWKInfY=;
	b=a1LMx5kfEMTsJLeTO61BpA0AdEjgmBBdK3VLO0Vg/MPVIxAeqrM7ekVSqj1wUDjhPLY4+C
	MyO1L4Ww8KdyOqA368QyjPyiftAhiAg+V9PgME8/Z63c67LnUUkCv30d6+1XtSLC9iFl4g
	6PT7OjG6V/+xsNkHsCQb0B4FAAZ3qCw=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fDqTbPri;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7E91161885;
	Sat,  5 Dec 2026 13:13:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B929F1F00A11;
	Sat,  5 Dec 2026 13:13:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796476382;
	bh=PBTJcx05IGeq1HdMkbOeXs9pkseP+q777aVGoWKInfY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=fDqTbPriY1pJoLW6v+YflIUFEF/xP0EFpPRQ2GLOMX3suzj6ENXAnlSr7VMgZBjsH
	 gsvJzHE0jSzSPmuW2zd4om25W2GcRto5qbnNqnxQNT3T28Y5kEccCYAv00wZu16Mnr
	 0H7ARhj7Z1MCKnOyEJu0RPYlq9gw8K0amA8LZAAi3db9fBaTQRW0dxTRH75SNsJKbY
	 fj8gNrkECm+doNZNZQpG8y549pSF9ptcn48SOKQN3RuSB8bVnp/PLL3taZOFo//dEx
	 jyjhrifnLQy6KgoU32H+XUeHcHWG0oLzFFIuYGmRBltw06sSlPGb6sD5rhqD9mBe7U
	 bqhZcEdCImCuQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 1625C780043;
	Sat,  5 Dec 2026 08:13:01 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sat, 05 Dec 2026 08:13:01 -0500
X-ME-Sender: <xms:3A0Ua5rQJ9ozT9iE1m3VbJuDteJOyt-uAUqNF5sf_MkQnK53eNenFA>
    <xme:3A0Ua2cB5V1gEHcBcQDKIkroPErVuhOAPp-OwWSDKSah4OqvDkywSG_HzTR94Hrid
    zsf4fCB6n6cGtEcJJTf5AfhrnxuY3gwiQ7Mk90NM-J95MFrjxDpeYha>
X-ME-Proxy-Cause: dmFkZTGUUm3XUhpYRRPZLTwGq4gaGfY0eoOdrEPSA13sA0SBnaWsb4ayrS0FPmPFJpFjZq
    F51kjFsJGThXtSf2qtT3D1NBEG6wv0swdo7Gtk2P8w63vxN9roaCmOQf9ztHfLsrZO7VBk
    TVZCIquQKPdqu0cuSP6PXrHzEVALC+r5WIZdFawrnqjGaf3Jks93MW31HtOX69d7lp316H
    3w5dz/gFZOTAqnSXzLohygFlQhk8xx9IkL3qQyBpR5wWsP3yMli4/edLEKpp6YmB6KYmWu
    r2L9HEhbejcauhIk+Wh4yMUDM0mbat8NUQj9An73XB7SS1f7oWqNGV3qRhcXwu3gB+WlFW
    qcZF35fJHQ7FmUf+Kgo5EO/3tJbqSzRA57rj7krkq3wMYQV5uUd55xin6H3I1MNibU7qxk
    gwPq8oqG2vEsyvP9AL/2tocbwkN2OfYa8GvVLMJ53xGs6tVOlrD71OE1cRBxsxZ+gblHWm
    VPZuyNaywI98bO5m3j3gKrjJazvfzo/fAWgeTq2cjARooAQMB98uxCqm/m1mtnIwDoYbeg
    /tV1ZgRFUp+f4+ullS82UbTH3KhjIDdaYb+G30/WWdkzW9GtiwoYb6BvT7uQwAGFr5NwRN
    ybjzXM9yckprgGVSMly25wQ0PETiT79hoYHUoSxU/T56nxUZ1YVSWYFhZAQQ
X-ME-Proxy: <xmx:3Q0Ua3O5WPyb8FiFV1rEJv_67CuRV26up0UDrm4TuUwJnEMtBqHf_A>
    <xmx:3Q0Ua3R926KmuDzT9snShT7htRha6lnCgGscaWpRFAF2PpMQaCZvoQ>
    <xmx:3Q0UayWa6CWT4LjYeK1nQ9tw7y3y_FaYrTCHFrvbhWcXyoC-N-6YtA>
    <xmx:3Q0Ua4TCLyygR5UDc7aUJR_NeL2y4XKAYGpBD-wPXXEGfOwHhzX1Zg>
    <xmx:3Q0Ua1urKYI9hchYx6IKz5fnDnTxc3OXpNCwyUhhGn_8d_ficfAVXjjx>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id D3FF2F60088; Sat,  5 Dec 2026 08:13:00 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AuvvtD4j5FdZ
Date: Sat, 05 Dec 2026 08:12:40 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
 eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
 martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, sched-ext@lists.linux.dev,
 cgroups@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 mason@kernel.org
Message-Id: <20261204233428.14861-6-mason@kernel.org>
In-Reply-To: <20261204233428.14861-1-mason@kernel.org>
References: <20261204233428.14861-1-mason@kernel.org>
Subject: [PATCH v2 5/8] bpf: Don't start a thread walk at a released task
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: E1E5140009
X-Stat-Signature: q16bnsj335baae7k3ie6wxctqqzoqkka
X-Rspam-User:
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796476382-995527
X-HE-Meta: U2FsdGVkX1/GkUWEXXpvl+ViTtDnM2MP0gCzj/uvpK7WFlpkz7kfP2hT4yuq0zS8KC817p7bqigxnAPZrJovIpIivsc5PUjz3ssZLnQY1LNKuTi8/CLYUeZu4ut2QBCQQo578k5pn9k6wd5U4cmjQTevGO74eN9vN3LB6ORtfRjjW0sxRF7KB+C89ksvk7XxjGAioQBDb3oDcGGlVutQVA2YFqqzgWK++FpKrdSxObGtB5e7hFQ9B7nZcf6Nfyy/pBs6rZSrlRmYDYz/vOCs+t1lF/8A44qxpp9951SO1NtgcHEckpFEzKnM3soGZQyYCfIy/84OJLqK1DuNG5jTxrRdURxz8IiwPcFHUpuIyfKkYAZqxx4b7Dti8FhBzUkIKuY67UDloCDsmBpgceGVZalmBLombtBbdMGfT34bSAD3CTI3wG3dwFi96RYkCt0bf4+R593WCVtYAR/7TbqoudAUHlaPx8rbuWDBH6/eWu92DjzQQqzQNcXGdnmbACdoXKM61MNG8iqysUTkIEZ6L9nQoZMjPFvHveCtme3HDYsv9cR0JEQ3JOCm6TzFgZLcswikKcbRxDVUgjsmISWdZGKCsLPZ6/4/nZkrl/rIaQJbyfUVjs0RWoeUykndkmpyXTPeSYN9F3VKujMHzRx4k1OPFafL7xmWKGoyGu9z3zntw0DdBHUSxgLPdk3pVWnb1eqfhTcT7FJrNBsADBVQTRKWhqNTNcsmcLgNbX+lNHQrQmDmkFTTw9GMP2Yn+pvjbAnU3NR8CtBZsp1ljKqXT7Bph8ahrdBySjgLVs0NMeq98mDYfEMbmwHo5saLLXFVHzHk+dLLSqb2vyg9HisEpS1pnZhhxBI5NmiL6J4QnaDDbAv4aNLpTtJVZnz5YCPpbUUYT2Kccd78EVp/HwnyThqlLecFv9Mo0VsMvr9zdTqQ33AhYnpzA/bcLAR53cXYWnmyOBqHc/aOIig+YSl
 WKVwqjBv
 w4mYE17PH2OhpORB+8VqQsxspg2LwAIlMF9W4QdQn4HECZml4r/KeMhsxdKxhLo+iqrbjBbr5SEwN7neVUJ/aMijHT5UcIfp+shVXdP1Gv02wH2QNR4NWBj8Ge0GAPRLkQGb09NzS/OZiRD8R3j4B0oEy+JwbHGgrOVI0tnZYg0CgpgyNVVW5Pih7LMNQQts8coVRyRquYTE+fY05yj3XAHdBUhbOHewR4nbJGUNxPJovY5fnTblec8QizIQWJR8HMquhPwEvseqKHEePiu7DMXAu99yqtM0qqhRLkezQrqIwuKbyBJl61MPMRBXP1zNGOLtOEhkl6Um0GlRew3UfxtjJ7ft70n02dXigofpxhL4wjIIna9YdLBsbo/xe+1DObDN9Nlo7LmU/KYiBde3eGWjrhBhIOQ7GMuvuNaip0ow9Ut4gbpchTpjB8SXzJwLePQg5yXdMEVzX+dTc7205LPScVqyjyxR417fQQUsMTAP6cVSt/dqwdpHHItWoLHwre+Vr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

bpf_iter_task_next() can hit a use-after-free if a
BPF_TASK_ITER_PROC_THREADS walk starts at a released task.

bpf_iter_task_new() doesn't check if the task is on the thread list. If it
isn't, thread_node.next can point to a freed thread:

    release_task(A)
      list_del_rcu(&A->thread_node)  /* A still points to B */
    release_task(B)                  /* freed after a grace period */

    bpf_iter_task_new(A)
    bpf_iter_task_next()             /* returns A */
    bpf_iter_task_next()
      __next_thread(B)               /* use-after-free */

The fix used here is to refuse the walk if pid_alive() fails.

Fixes: c68a78ffe2cb ("bpf: Introduce task open coded iterator kfuncs")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/bpf/task_iter.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 2ee7b3b3c10be..a5f0849500715 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -1145,6 +1145,9 @@ __bpf_kfunc int bpf_iter_task_new(struct bpf_iter_task *it,
 	case BPF_TASK_ITER_PROC_THREADS:
 		if (!task__nullable)
 			return -EINVAL;
+		/* ->thread_node of a released task is stale, see next_tid() */
+		if (!pid_alive(task__nullable))
+			return -ESRCH;
 		break;
 	default:
 		return -EINVAL;


