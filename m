Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C9FAA606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 02:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bG0b3iMo
Received: by kanga.kvack.org (Postfix)
	id 20C1F6B05B6; Thu,  3 Dec 2026 21:18:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0FB9A6B05B9; Thu,  3 Dec 2026 21:18:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0112A6B05B6; Thu,  3 Dec 2026 21:18:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A979F6B05B6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:18:16 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1796B160236
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:18:11 +0000 (UTC)
X-FDA: 85504690782.18.D5FDE1E
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	by imf30.hostedemail.com (Postfix) with ESMTP id 3942C80007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:18:09 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=bG0b3iMo;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf30.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.180 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796350689;
	b=RknkGYLSH2pyLI5fLAuegTBgavlHpH2XQNJi3qgW/r6wN8YcSG0hLdbak8J4LmzBEE+blb
	+e/YhTIr8o9BKg8bShgX+WE2SWhr8zLos8Ab6iKEImiMnC3JM1Sb0Fe0oKYNWXcfE55lkj
	JuI8Lw7I2u1lItPB90upcHxLSLAUjWI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796350689;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lskAjMt02yDOboEFb7ii4TTd4T+LDvnNAY94zqfInSI=;
	b=zfnPJjgc1JkG+dolF5eaWwz+vIfYJqYZeQfRMdnodqmb22gA4KK51ihLoi2NOQjkit84Jc
	uQTtvveEMbRTRMpvl7048gNHFFnHOmC2ZJKXcbShae9h7xxaU5nfEgovcbBkzDHwC+DdIN
	g6Z8Bzkv6DM/8tYJrHaJVjI8WQAcqRQ=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=bG0b3iMo;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf30.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.180 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b503e2a87bso4656627b3.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 18:18:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796350688; x=1796955488; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lskAjMt02yDOboEFb7ii4TTd4T+LDvnNAY94zqfInSI=;
        b=bG0b3iMoACyBtXAKYGfcZA24gQDLK9221ebabiKi1I5rb4rm2t2F3H8TjMU3X04wPp
         AFdhzxPwtvWdL4DOYG1gBXDFG9E9pKb4pDih6Mr6L2FPulvgw6J9uDfDooxZkUqTfDEm
         BkPAaM+/faOKxz4pGi/6kPTHimjsocJYScWq8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350688; x=1796955488;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lskAjMt02yDOboEFb7ii4TTd4T+LDvnNAY94zqfInSI=;
        b=dph1XDwEvr0fLhSdIqT1pAjxhr7DkfDnbCXl/MxZYd92k5B6WY3QoUQNxjpongBYz5
         l9Bx4WmmxXClhZ7rxuneY3YlGqhfYklCWxOeaBdpBZpiqfE1AFR511mwjhBES98bpNcf
         Vn2WvS1gXhCGKpNKDCrYNM31JaJSVf6qZbj8Wf4pxlTUg2pVyt5Ft3Q6Gnxovne7hcNH
         AMJ7Z8BpEDDv6GczI9SL5spZM8XyoiBMJ7MVjUtMj4Qjvfhhro32dDFgD+akD/rXqklm
         7OET5TkaRCqTWC//WRSWydEZ39+MtNHZDODtVXwNUdtZ47UBfMuIIZjYRTVUV+Ykg9T0
         s75w==
X-Forwarded-Encrypted: i=1; AL+hErERMriBI30O0dFnhGbOWmoDPh1PmsOiTmUVciyy+I9796QLMxX6SkXi8MYOeV0o+lr7u/hT1f4zHA==@kvack.org
X-Gm-Message-State: APuU4Z9IL1TQIe2IH7UXzYqeCyh6xkx2pmsTrUK8Ze7wAvhKNs0F3JAN
	NupERTjkSs+gH9hL8n6GBdC6bhAz7Uj59i08ENvOCjURxO9GEMeg9vRJDiBM8W2A3f8=
X-Gm-Gg: AZFdTZeBPM5+BrtHTIfOeRyCZC9nOnpLJn66ozw+AxJ70SAZgvc5MgQVjVSy7IQ4g9i
	EAIXDhKpKkVz/zTEmI7zMCVs0zpEaapmM1H/UkO3zT1nkyF6nbZ2jJTzRt2IyG8fS7bH9m+XS1X
	p1XYK/9O6ZtFHXhMnnQ74056a1pE/bdzzGp+pn5WyBwexBFmEHbab0wx78lKVI2RPtPFQVNa2OL
	9NLXzrucJktM5eonH9Iacd5778jy43Gski8cEbwlKb0Yd3yyvjdCaMEJFG5aENhY0rlWlNRjuN0
	/711j2Nub9hhF+rrbRizA4oPurJAaoJRQfdaed4nKWTyzUGeCBu8tWt46P3f3llzGU6TDJTgZFS
	H2KFIE9ZtMt9u3cb6+2L9t8r6k26Oa0h8hqoCjbZGnzA39KsX03560i3KtWA3qFTuZBWXUm3Nrp
	RD8TPfuhyIzH46GVNenmKq86XQaULVawpZxLomjFAT0gfArQrqef7+QlcnUGb/nq5Yq0Lmnj25Q
	/cxAad28B9MNvyqsfmC5e503OmI46p841Lt0MGwbGHtRCjY23eUhaDRNzQtXj+2rpiklh/Kk8Tv
	4hLtzhTuHrYRuMpjhEDDEb+u5X45ERVyz9mFddCfmt+4g87FW1aVzqv3WDIRtxlToV/kF3TojTu
	co/7uXErb1RKdpQMFuHK5a2TkQo5HKkghTX80F0DBVjiNT2Sg4TdU+PrFyLyUMQ32Dh6ut50u53
	kp0ZhTWjsf1xD6jFobbXKzLLJoJQ5xEdn8kZugwxzEMbxr6Is2WZIXPyCQkxTqr5A+/X7WRF53a
	WIffKg7LdOu+xbjnboByjw=
X-Received: by 2002:a05:690c:3608:b0:8b0:df71:44cf with SMTP id 00721157ae682-8b660662a9emr5060777b3.15.1796350688133;
        Thu, 03 Dec 2026 18:18:08 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d5c3d3sm3868687b3.22.2026.12.03.18.18.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:18:06 -0800 (PST)
Date: Thu, 03 Dec 2026 18:18:04 -0800
Message-ID: <13002a6c2eb14ec996c921acb97dcb8ef28d7cdc.1796349991.git.chris@chrisdown.name>
In-Reply-To: <cover.1796349991.git.chris@chrisdown.name>
References: <cover.1796349991.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/3] mm/util: don't let get_cmdline() stall on file-backed
 arguments
To: Andrew Morton <akpm@linux-foundation.org>,
    David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Chris Mason <mason@kernel.org>,
    Paul Moore <paul@paul-moore.com>,
    Kees Cook <kees@kernel.org>,
    Willy Tarreau <w@1wt.eu>,
    audit@vger.kernel.org,
    sashiko-bot@kernel.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Queue-Id: 3942C80007
X-Stat-Signature: 81azmyzddej1npdjzo55kz9fumecgsnr
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796350689-381984
X-HE-Meta: U2FsdGVkX1/aUu+lOuqfFKBI6m889ItbJCez3afx7MymxyNm3V5dSPbluuutrZyfxPpbzdYvLcLhGDrfInw1irTSnMKgjicuXxy7qYX/ZURjO++7vFZD5LZgHrdHY9dSz6WjVY+UvUH4C9vV4dUM3DdfH8JO8gF/gnVrt4UK9aczJa9vIS0q+y8H+P8ExM7Q7t5RgcyeG2jGAq93jala5dSd98kAeoAaK2bRrXAltCA39ZUIYkkckpachj2V/F6PXrhi56hB8mV+FxnX5BSsKnV1rZ+N0JVVTMNdcvPprShE8NQYEEa4fqzTw6p9WT4a+HT3DM+/DzSBfvICfre45fPC6cR3nFch4DXouLVw4A8TvOTTzHSu+3Roa3o6VCEVJLREixefB/Dltwouf+hLYHM3vu1zhbZWf7d0NRnIvV+eHsw4Q8Lrc68VB6heNJwtVlLxnz7shBY/vSFjAbWO8E+2F57+GZjz+U39PF1Lj5+XjE77ImXgYnmsaVVyeWEQbk4WHyDk5g+ovAfpASFDg0TaQX3B778rf+P/7OWyP/JhGBN9g4oaB49bTv6n0yCuei0cJCAddOIfYxcPheukE+G9577Ya+V3bypbGfUWRhEY84+dXd7/AEKm0d93sIwG2ktsiPR7Gcyiq5Ab91FDrlcgEujWLpWcfdaf7pvvO6nPTXInKMhFlvWBNMKS3arPqnGQzOrHRTSt6PTDkGkbrdgoFyAA+sYo3F71vw5XFnUpr4bHIXhm/AKBvroM1qO45bWIYJAZqhBL+Sj8VqL5zA3evg3EyrmtT4ZOzS9kbxlXHGHB0AueVcK+AaETf+jzyXNrhuJ5g/MUk1cUQLOBbXM/RIYK/2NeToxf9R3FResVTYc+c5CfZVtw/g2Rvcq8ItJ3GuGffid6bOHnDbo11ol9BCPLJfYu4UQsLRENKfKmG0j7fQe6tfa6V2L4iktsVzQNY1MNt4oIWtWI2Ji
 AGAw1EK7
 fJnR/zGHP9TUB61NjmNyI5ILS9EMl2UbH87pW49J1IHGpcdDg3IbxgqK2M6uq/iVXDrB+ShlVFW1J2MoRoutYDn3G61JjH2tu22HMWvhWzk7gMqrmIcdf/G8wxSyXv0fUr3u3XilNRJ3HHN2eFUp6O4vQrybU8gNo9EcHnmrK+33dQwMI9dJsxTACA51E8XerUpGjTYk3au1wPPOUZ/jjN5WP0LpLGzQqJo8sZFe3ItM93SzlfVjMY/NixRVJHQ2EDcMeB0pW1/nFxGfXMpUmBgpkfnKwCV7ceIY0TSvl/wVcl/aIQN87rADYqbOlnERQaArc/TEqC4aqUtHpEs1/2A50522sD8cz9IyQw4zhbaxUFQwB+6qPjBxMGb5TDzfauqk/odfiBg0IoJxDxFtCvSK0l1N3cAtsafWB54C6icpQG0jnuMQxI+7rJYk6RQgxjU1lxqoozWtrt2ZvEf5dOYXvp8Dzdcnt5Sg1MHlel7r/U/tMxR1qOlpuer9fhyq7e0DU80csko/mWE/0Wi1QhT6CZm9D8GeDpIeXGwAD01gSNzNd2IJqbEz05dcJ9JQFSAwZsuXAOrpbAnlz8cAdVwlv3vRH4cofU2WBzco53iO6d5jtZTuz+9mKOuX8Jfjy/CPsmzBiA8LLH8M9whMZZ5DM7VlKOJJFN7MMT3AstnHc/oIRzMqkI77Rkad1JOOxN7IAJhs8y3fRWFXLFIyncI/uXA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

get_cmdline() reads a task's arguments with access_process_vm(), and
in the setproctitle() case reads on into its environment. Since
commit 7f7ccc2ccc2e ("proc: do not access cmdline nor environ from
file-backed areas"), /proc/pid/cmdline and /proc/pid/environ pass
FOLL_ANON so that they only read anonymous memory, but get_cmdline()
was left alone and still faults in whatever is mapped there.

The task decides what is mapped at arg_start. It can mmap() a file
over its arguments, or move arg_start with prctl(PR_SET_MM_MAP), which
needs no capability. If that file is on a FUSE filesystem whose server
the user runs, the read blocks for as long as the server holds back
the reply.

That matters when the reader is somebody else. Yama reads the target's
command line when it reports a denied ptrace attach, and the msm and
etnaviv drivers read the command line of the task whose job hung the
GPU from their hang recovery path, msm with gpu->lock held. So the
task that hung the GPU can also hold up the recovery.

For example, take a FUSE server that waits three seconds before it
answers a read, and an unprivileged task that maps a file from it and
points arg_start there. When another of the user's tasks tries to
attach to it and Yama denies the attach, ptrace() takes the full three
seconds to fail:

    PTRACE_ATTACH returned -1 (Operation not permitted) after 3.002s
    ptrace attach of "FUSEARGS x"[109] was attempted by "/tmp/cmdtest file /tmp/fm/f"[110]

Let's pass FOLL_ANON here too, so that get_cmdline() reads the same
memory as /proc/pid/cmdline. A task whose arguments are not in
anonymous memory gets an empty command line (audit logs
proctitle=(null)), as /proc already shows it. The task decides what
its arguments say anyway, so this doesn't let it hide anything from
audit. With this applied, the attach above fails straight away.

Since commit 775abaa42585 ("mm: do not call vm_ops->access with
FOLL_ANON"), this also keeps get_cmdline() away from device mappings
with a vm_ops->access handler.

Fixes: a90902531a06 ("mm: Create utility function for accessing a tasks commandline value")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/util.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/util.c b/mm/util.c
index 338f259b0035..c250aa088046 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1048,7 +1048,8 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen)
 	if (len > buflen)
 		len = buflen;
 
-	res = access_process_vm(task, arg_start, buffer, len, FOLL_FORCE);
+	res = access_process_vm(task, arg_start, buffer, len,
+				FOLL_FORCE | FOLL_ANON);
 
 	/*
 	 * If the nul at the end of args has been overwritten, then
@@ -1064,7 +1065,7 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen)
 				len = buflen - res;
 			res += access_process_vm(task, env_start,
 						 buffer+res, len,
-						 FOLL_FORCE);
+						 FOLL_FORCE | FOLL_ANON);
 			res = strnlen(buffer, res);
 		}
 	}
-- 
2.56.1


