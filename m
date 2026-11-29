Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6DC1606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 08:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGACdhW4
Received: by kanga.kvack.org (Postfix)
	id C5E0C6B05B1; Sun, 29 Nov 2026 03:46:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C0ECB6B05B2; Sun, 29 Nov 2026 03:46:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B03A86B05B3; Sun, 29 Nov 2026 03:46:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 892EB6B05B1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 03:46:06 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BA05BA032C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 08:46:03 +0000 (UTC)
X-FDA: 85487524206.12.AE73510
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id F084540007
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 08:46:01 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VGACdhW4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795941962;
	b=Pbtah9u2HlaUoayb+8gJOFnn0fpO377EVwy4/WcTCQDT/u22VWVSZ1PvxDSRyCCcwBONxd
	vTh3QnMdZnlHUKZmoGHbq5EXDYDqgB8ZJM3TP54OiHHuxB12NbjuEcmrq7KkJSmhnu8pkA
	n96xKuwJ5+iXhY94IKJhOcDK8J/wqhM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795941962;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eo7U2FbnxS53nD69A1zV7ucNbyAlXOqAqRxbzjv8iNU=;
	b=iIRvY4TOC5JdBRXtT++Ph6J0CtxO7DIaMYmKa+yD+tOAId2PucEOW5rLSS0uBMmnVb5mcx
	hpaTXOcitEiAKHRz0qvJuOKz2MxHhgixS24bZnZ2ztVxKYfWriQMrhiqrAe2kFn4XvbZhL
	r57NW3AijDEwqgQpkMeAKAvAgvOy9GE=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VGACdhW4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5E83B60A58;
	Sun, 29 Nov 2026 08:46:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D6BF1F00898;
	Sun, 29 Nov 2026 08:45:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795941961;
	bh=eo7U2FbnxS53nD69A1zV7ucNbyAlXOqAqRxbzjv8iNU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=VGACdhW4CUkzvGLctZCduKKCNHrzq3vEElABCOoWu2OvGq49ISNd4dgEqcbYCjoVf
	 Vj8o6VfFNn8LG0QDZ+jGqHQizHfYEUHI6rvS4NeTFYpiPsiD5k9Nk7Ee6wLzsqFEXP
	 HkUM1mkHvo1lAAN69FoegMVc/zOW3g7spTY1XdReKjuGYpSNbf/DjuAZZwNf/EQoAx
	 An6Kyj35hvFJslpgDYkaitfbaky86k8Cy5o2W7PNIo9sK+7CcEhkh1oS7RT8JjFK2B
	 BpWqEwlS3X+QwF9P3yRzTJQErdLvxImsDBYF6aouNmy3A8Xb+67pXK3WU28kWTiqff
	 W5IBYc5t4kEvQ==
Message-ID: <c182f78c-49b7-4526-a3ef-fd56c1b12c0e@kernel.org>
Date: Sun, 29 Nov 2026 09:45:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mm/util: don't let get_cmdline() stall on file-backed
 arguments
To: Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Chris Mason <mason@kernel.org>, Paul Moore <paul@paul-moore.com>,
 Kees Cook <kees@kernel.org>, Willy Tarreau <w@1wt.eu>, audit@vger.kernel.org
References: <cover.1795891579.git.chris@chrisdown.name>
 <3b7ddf9df487575f1fafa7c35d8653ba0181329e.1795891579.git.chris@chrisdown.name>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <3b7ddf9df487575f1fafa7c35d8653ba0181329e.1795891579.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: s6zfz9r4eond5g1zz47bnh9dkmr7ufte
X-Rspamd-Queue-Id: F084540007
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1795941961-213654
X-HE-Meta: U2FsdGVkX19DAHJUi+nxxGAKW/FErJUYp0G0mFbFK4ZyB8fAiOg7HiTxU6PeVn3IyZNvItnoiE5nc7pTv1ZmVAiZM8sw3Exxm77VsTFDou6HXZUZ80U9JjAOKIKSFuKtcjVyH7Y+gCnSvk7WaY6NzVN6nKfPD/eOJOyUbIw54aTQoSjPuF5Xwg5n36hH+Ml4dE4Y6v51HnYuYn9S0+mu7WApO1pGQbNpbWhI6nUSBGG/yOabA1sdSZeEmALQqAfrP2kW02OXESS8gFLztuEsCKnqhOy/6FTvC2OexmjG6p2lX1sgEPX8GsCTJFP0P3bkd5cqFWq/OhuYjp3HfqTn/Iy6vaymGLIhQJlhWDuZhch80vzih82Jz3YEjThUQ4FthVrjpHZZw/dLSlfKVtLlgOu9Bq1veA9keKnBgU4Z0WhHblhQroXqzzHvfxyRhdODcdNuFpfzSLTBUMB4NxY37mSc8Ck50sA6QkggjsitksO44Uqks2UyWBrMq72PYoYA9YtqFXr0c7aJ23oaD7yYmy8fX02vdE3icGZuThG6H9U5nqUc4qMFEojyEre0IUSUWoSVW9G9bzEw9bDM754OqpihErz9KbNbV/wYUz/ygrisvrEFOtzkk+3vVKR6ZIUwEUVrIYIzldyUJ4H+NtY/GdgMooKps4QLyALPzMqtQyCtB9p8Gil61jZyKt7FkXseiz2aUlii6XfzXslmB0RKpZCc39MVO28TDvY96xgIs/hIXqB/cRZKrNg1dyTVMW4WD+DFSA3XdkYLc7ab5vln834toNXpoKKhpacg1dr/RSszNJn1yERIqnQuN2R/oxfvhVH9WEyAW3WE3yCBowLWFMoBMXYV7TRDJXb7rhVytrm9aKvEhW+9klLcGJ0zbHzCmSjIyf34DsA13lyzMM9G2jjzfPbfOeu/NCzD8SWCQCclrEIqNejsybOgtKdUV7xW0vozklUXdMYdM2a5ZlZ
 NV1U63eE
 +qDiKOiHiVP0dMQ1lgqN+GIK7aoywwcz2phmvxf0t3OjrJf9j7lvAFa7h6UpcnavD/ZrBxQ9r+ckdxLKsQrxeXixn1iKdlOqzoAxQvozT6FeL5YsgqoVjWq/tcgAjtj8+gdYLa0lPXVowLakgAtagc5dmzviN14vctfcKjtkQAJ428KGJtIhta05VFuVAbU6mA2st7cR5xB6okjbCjTloQ+n6RIRhlNSnDHMJ8dLXlMAGGhGX5ekpPLOOYkoC4ZdlN4gxE6uuCpPay8awAbUNDy5QeQGACjwUab452kBK8YqYAtFBalkl6F53W6guaJJTf1ZiJB+40O5KUHwLBTH4ujxtXHy3JxQxNPPLLTT6k6Zblqbhjojb37kJuDdjIJlNPgBNgDzwWeVceGQo3D/sUyNzLoIIAI1w8kvQfs1uDZXjlIecQmSRn0q7cXKlvJFcFnUoO4hondDPshrUfqHxqGSSFzFsroKYuBOKRdSq9QWw1Yr2yObt+IN9fW5c4WJTVmWmz4X9vzggc3XltIOdGSnzESrNDjJbHC1PzhHdhQw7E46VB2Q7wO19z+2fTFzj4hrfPrJBnQthr5jcFWMXMpG7dw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 06:51, Chris Down wrote:
> get_cmdline() reads a task's arguments with access_process_vm(), and
> in the setproctitle() case reads on into its environment. Since
> commit 7f7ccc2ccc2e ("proc: do not access cmdline nor environ from
> file-backed areas"), /proc/pid/cmdline and /proc/pid/environ pass
> FOLL_ANON so that they only read anonymous memory, but get_cmdline()
> was left alone and still faults in whatever is mapped there.
> 
> The task decides what is mapped at arg_start. It can mmap() a file
> over its arguments, or move arg_start with prctl(PR_SET_MM_MAP), which
> needs no capability. If that file is on a FUSE filesystem whose server
> the user runs, the read blocks for as long as the server holds back
> the reply.
> 
> That matters when the reader is somebody else. Yama reads the target's
> command line when it reports a denied ptrace attach, and the msm and
> etnaviv drivers read the command line of the task whose job hung the
> GPU from their hang recovery path, msm with gpu->lock held. So the
> task that hung the GPU can also hold up the recovery.
> 
> For example, take a FUSE server that waits three seconds before it
> answers a read, and an unprivileged task that maps a file from it and
> points arg_start there. When another of the user's tasks tries to
> attach to it and Yama denies the attach, ptrace() takes the full three
> seconds to fail:
> 
>     PTRACE_ATTACH returned -1 (Operation not permitted) after 3.002s
>     ptrace attach of "FUSEARGS x"[109] was attempted by "/tmp/cmdtest file /tmp/fm/f"[110]
> 
> Let's pass FOLL_ANON here too, so that get_cmdline() reads the same
> memory as /proc/pid/cmdline. A task whose arguments are not in
> anonymous memory gets an empty command line (audit logs
> proctitle=(null)), as /proc already shows it. The task decides what
> its arguments say anyway, so this doesn't let it hide anything from
> audit. With this applied, the attach above fails straight away.
> 
> This doesn't help device mappings with a vm_ops->access handler. GUP
> already refuses those, and __access_remote_vm() then falls back to
> ->access whatever the flags. [1] stops that fallback for FOLL_ANON,
> and with both applied get_cmdline() no longer reaches device memory
> either.
> 
> [1]: https://lore.kernel.org/r/20261122-access_shite-v2-1-808d8d2aa700@kernel.org
> 
> Fixes: 7f7ccc2ccc2e ("proc: do not access cmdline nor environ from file-backed areas")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  mm/util.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/util.c b/mm/util.c
> index 338f259b0035..c250aa088046 100644
> --- a/mm/util.c
> +++ b/mm/util.c
> @@ -1048,7 +1048,8 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen)
>  	if (len > buflen)
>  		len = buflen;
>  
> -	res = access_process_vm(task, arg_start, buffer, len, FOLL_FORCE);
> +	res = access_process_vm(task, arg_start, buffer, len,
> +				FOLL_FORCE | FOLL_ANON);
>  
>  	/*
>  	 * If the nul at the end of args has been overwritten, then
> @@ -1064,7 +1065,7 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen)
>  				len = buflen - res;
>  			res += access_process_vm(task, env_start,
>  						 buffer+res, len,
> -						 FOLL_FORCE);
> +						 FOLL_FORCE | FOLL_ANON);
>  			res = strnlen(buffer, res);
>  		}
>  	}

I was about to send out the following in a bigger batch I was preparing:

commit 43092c5d9f6e0f10eb8ad761436dcbc14b043743
Author: Chris Mason <mason@kernel.org>
Date:   Wed Nov 18 22:16:20 2026 +0100

    mm: read only anonymous memory in get_cmdline()

    get_cmdline() returns internally what /proc/<pid>/cmdline would expose
    to user space. Both implementations are separate (which should probably
    be cleaned up at some point). Commit 7f7ccc2ccc2e ("proc: do not access
    cmdline nor environ from file-backed areas") restricted only the procfs
    implementation to anonymous memory, and missed get_cmdline().

    Consequently, other subsystems that read the command line of another
    task through get_cmdline(), such as Yama, can get stuck in an
    uninterruptible sleep if the command line is backed by a file, for
    example on FUSE.

    Let's fix it by passing FOLL_ANON in get_cmdline() as well.

    This can change the command line reported by various subsystems,
    primarily in audit records or logs. /proc/<pid>/cmdline has behaved
    like this since v4.17, and the task controls its command line anyway, so
    it's not really bad if this interface fails in more (uncommon) scenarios.

    This has medium urgency, as unprivileged users can trigger it using FUSE.

    Fixes: a90902531a06 ("mm: Create utility function for accessing a tasks commandline value")
    Cc: stable@vger.kernel.org
    Signed-off-by: Chris Mason <mason@kernel.org>
    [ david: simplify description, drop comment ]
    Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

diff --git a/mm/util.c b/mm/util.c
index 338f259b00351..c250aa088046d 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1048,7 +1048,8 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen)
        if (len > buflen)
                len = buflen;

-       res = access_process_vm(task, arg_start, buffer, len, FOLL_FORCE);
+       res = access_process_vm(task, arg_start, buffer, len,
+                               FOLL_FORCE | FOLL_ANON);

        /*
         * If the nul at the end of args has been overwritten, then
@@ -1064,7 +1065,7 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen)
                                len = buflen - res;
                        res += access_process_vm(task, env_start,
                                                 buffer+res, len,
-                                                FOLL_FORCE);
+                                                FOLL_FORCE | FOLL_ANON);
                        res = strnlen(buffer, res);
                }
        }


Guess which commit description I prefer ;)

-- 
Cheers,

David

