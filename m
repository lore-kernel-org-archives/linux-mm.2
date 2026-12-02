Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 576FC606A330
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 20:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6sFDdpU
Received: by kanga.kvack.org (Postfix)
	id 6DCA06B063A; Wed,  2 Dec 2026 15:22:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68CE46B063F; Wed,  2 Dec 2026 15:22:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A2AE6B0643; Wed,  2 Dec 2026 15:22:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 33EFE6B063A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:22:00 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A6D78160487
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:21:59 +0000 (UTC)
X-FDA: 85500164358.05.57E11E5
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	by imf21.hostedemail.com (Postfix) with ESMTP id C935D1C0004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:21:57 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=r6sFDdpU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.48 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796242917;
	b=KggtAQ7vKvlKaTHoh9mCBI0ImvfiA0BfJu1guuLA01KJ+NEY9RXviQxvAwkDhN1tgKes0R
	EtiYzXrOAJ/FlVs+urd5fvIGU9ZCatCrdaRKchnDcAhEpGECjRCDUvpbG8GcpSjWI4U8Od
	hdfM/BBSR1YE3UNElTFpm8rR1BSXjnU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796242917;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HFs0SoLX//+eUCwXt8h2chSopRrgrZczI4viymIxcwU=;
	b=rtyz76ztbX1eLJBN/EPkRAvVsSGUnBd9shDbr3cbVUpPd1GlGPC6bmoC6kPh7wLSF63R9g
	OLADllDbXEkRU7RO8o4VaK7Gh9Tbjqz77ERYoCJ1rfOQ3QRMdU16fBSNWJSkDXY09A54v8
	txLxEtGhWGSnQ54tBL+Cnlg7YjDa7WM=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=r6sFDdpU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.48 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-46556b9e02cso185832fac.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 12:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242917; x=1796847717; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HFs0SoLX//+eUCwXt8h2chSopRrgrZczI4viymIxcwU=;
        b=r6sFDdpUBnkliP/Ds4mkNVLu6SLDjEs8nOL9KHfgjO84z6cc38/nj8ls7pE7uKT79N
         7dN8gQKG0Ttc6VNT5RzO/DZpjMG8CF1G41kiO9E2MqO1pQ/v2kdJwy8V5RhnM/sxyjuK
         wPftC7WYZmR3Uacm6g/OSZjXIQKX6/f1c29Kk3srf3YNh9vsNUvwVW4nhJLzWcAhLfOI
         f/sLTPqPCNMVNsxsr3k872p4do1HULV8vNjdCmvyX5scQECqmrAICt9zwIHJ0O05L03t
         s36Zg4nuflw0z9wyZj3E+eFyDcAcZZ/9f+mKkXY82GgZgpv/qgzXbmXIj0ZXfmXFKy35
         PeKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242917; x=1796847717;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HFs0SoLX//+eUCwXt8h2chSopRrgrZczI4viymIxcwU=;
        b=iOierrjrY0HoEiWXjK5nL6rgud9I4vEXmPSjDoewCrti9tIi2lmzY8t7YYyJS2Jh2e
         +lB+2LYaoCEkwKD8+vm9XsX4jQPmB2m6pOamBbT+AKf2An5jyr+w2S5YrK6KG13D1S0Y
         6CvKCfaE/aomshAZj1Dp2i3iLjERRZ/YFpkQxEgzTKg809J7OM0f+baho5UQf6WTmtwV
         aAurs4c2ajXztBjeTaVZSwG+ciwmdkHRoJdAgHGk4lm+vmpCNXZdb6kbJOLMTGrcjOtN
         CliQB038YW9KV5ZBd5Q3AOhF00QJQmmeDqakDQoZhQs3J0ecXtlSTCqb4Vexa4ckNsyI
         R1rA==
X-Forwarded-Encrypted: i=1; AL+hErH5egm0iATVINeh2q5TjkgXVJsUKk2bohPA3yslotDWhwBKg2TwrTLP16iet5G6UiSXdFLwY1P2Gg==@kvack.org
X-Gm-Message-State: APuU4Z/NeeeGvZJvRP1rrMogl4/s/2WDambb0MMUHOs54561+qIAxDv8
	NANnc/cWafrmUWNSpsOiR6L1HGC6pMYW9PiQdDz7vWcMlGESrpfJgVPd
X-Gm-Gg: AZFdTZd1qW503aHDbqlwH8PKKW4OPQL5ic6PQxmFAMlAWU7NUL4FufULF8XlRBpqLWE
	wkLf0yKf51u8iMTUnlFXrx7lIBmSQkdDS315lQ8mI51C4OLUwCFwsBgP1ThlmedRPzIAnBP9IIU
	k9nTwmZyYskVDo6dvmrGcThOCCLMSSNLNIaErLPME8ndQaL2590wcpXCsaMgVfrLgWVoAsE05G7
	jnMYpaYVZbcivMqNNRHf2EocDhZZGbRMdpw21Yp1ywzLGv5q+hB9xwYqBctFhoVJ8+WDh8MyaVV
	uI46yBPZuYmA+vqfh3mY4bqHEXk0ZX56kJ4eGwDDmm+FejjQEpR/Ls/VxyUn2XW0iz9Fzl1jDj2
	CakPV6Kk0irhxVL4+R0/Lu20RhX2NJgWTmy9N7oKGAE+ZaRaNARaeTa2kBYYxOfyerM2Q3RVdxr
	Af3qmo3pxy9PRMY1tzXCD/WWHCu/8fp9QHb55tqr+lv5hXjpTeR3SitEG9XeZSq4Ky6Tv+hobNb
	rqR5UvAxi65Q8GrwLYVq2/v3vfc/KLJ8t4NrzK4UDH7TwrUuMA27r+7WS5Tjaf5IlD53m6bgn4e
	Dkul5k5svGviTNkXshtfBoXz1kNVVrJeiVEo9XKO+XWn479JCqaBMX2/Oho=
X-Received: by 2002:a05:6871:8788:b0:4ad:ab45:1877 with SMTP id 586e51a60fabf-4bb3adc44b4mr28240489fac.29.1796242916711;
        Wed, 02 Dec 2026 12:21:56 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5a::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc61659cb8sm38120267fac.17.2026.12.02.12.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:21:56 -0800 (PST)
Date: Wed, 2 Dec 2026 12:21:55 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Michal Hocko <mhocko@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
	David Rientjes <rientjes@google.com>, Ben Gardon <bgardon@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, mhocko@suse.com, Andrew Morton <akpm@linux-foundation.org>, 
	linux-mm@kvack.org, LKML <linux-kernel@vger.kernel.org>, 
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 01/10] memcg-v1, oom: do not sleep in worker contexts
Message-ID: <20261202191536.565275-1-joshua.hahnjy@gmail.com>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <20261202095450.296675-2-mhocko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202095450.296675-2-mhocko@kernel.org>
X-Rspamd-Queue-Id: C935D1C0004
X-Rspam-User:
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: yp97hppyj1imcapotn6tktc8gkrnh8mc
X-HE-Tag: 1796242917-755521
X-HE-Meta: U2FsdGVkX18ZXS0lomYP1OJLsVyFj3NtXwSSSJ7wkUvH3CARwIwxhrizRP9l10HcdT1w47gEyxYPZo99sV3IA8Lef5NolN9rHybAln0oqv8B67YuaYk287RA1CfOK58oEwoLddBIHxJddUZ/ZJq9o9Y67cqgH2PssezhylcgY58PVksMaJTz3HEAfQkcDuKaZmgn1eEKncgTKPczCf75ltTyGSGIYiZtbzQoboVzmmgCkYIzqPvHx70CbpKmH5rmlbJOxQ2DWGvYiwy5+cNvDzKht39JVL+4SN4kA3mkK1KTcsGbFCscJ9LccCFlh0fr+FwCb1eAvcwruLow2O0WN3wtquqYOner0v2ldiDj7ZD1+5ND9+kXwj+OQmuz+jo6e6XqMzLo8X6v94oUbk2RigCNCAVl6kA52i3TbMjynf0lwfpiolkMZ32cIQVlaZjOQNm92vtk3JFKsBzLj8EjgAj6L5K4kTYH/lBQpY3sbtNqlGRl2cbygTFwe7Y+sonpiAE/hcxFgikY4ZZAzHSr8rTomJrkhsMeT01meUTmMMn+iekEc2z81sCvFASAWQ634mql6m00PG7Xl80WYwXL3E0JA9LpduaaUDvsfZYaA7GpORzguH/658C98wYyL3ZXr6sCdSl//zfvKDq8+pzodXWd5foOLT1gu88gf0AjrA7cRQ5iuJYRxRY6GHhYIRUJIeNG+pTNRpIRHoNwE55iyQz/35NbQiWyG6MfAcayIm8FtNaCbvYfg6agWLxiLIRu6S53uZ62fKvc6ZLwXZPN6H3gKm7PxKviP7jwz4xoy/5TXpLiQSYDZkOMQWvOipe9CqmOf5A75ntoRE0lAUvvCget9nDy5AFCbMBrwn01k1OCSLZ2W8kBaGQW0y2ThlS0zYsUrA5I1OafilkYotmBtDzxBTsXQn0xi6uH/8/zARM1gUtvze1SbTrTt0aXDRKAJ93s0hy2eKRFchphSJ0
 BXUD3A71
 wxEA4jmNL2fPOEWaAgJK2ic15Tez0CnMuvz2LVe59xxH3Q784AamdUjz/Bsu0DIIXrdX5tNg71BGb/aDkj496eDVjo9hiX/rz6aSBDinFcSo7suv+SEtV182+4tor88STUMQ1dbRmSy7Y9ZpzzGLWD7C4q26o4xsRu2z/qVdEhqdsxruTTULxMQlQhBlcmPgsB7g1jslv0r8U5RdPqpURGMy7BaW8yU5fntV+6UYu11Cn3byC9LxSOJPyksEzxO9K1ctBrfAcYEK9c7rFSWq5/LRWsI6Ti8QmppIufxHnmUIZktR8JA4kYGg2QPjZ88Z0fOmiU7uu5LjHODMrilrl669Jc3pRwDUREwAJ7HKtu3CkPuKcLHaBpwNX2XgLTgSZsw2W3te1Ehr6rMFxt2Xdhboobr4YyWSd1OpHBoxvLEVz3Ygq4N4T5kf6DbvH4NnZfxo8J4eBOODQWe4b+dVnyRp83t7RJ1nt1T8hHktm53tc/cp/2Oa9h4BxCdugGbbhpy/j3cfG784jZXn96e6N2e91k0XnSQrX+dTzkdCEhSUy/1t3XXdl5169yCwbz/E+xTCF+NJwG6tplyNm3WLUo2yu6dXfbk6mm8vd2Du+W6XfQOtOey85FXUCc5WPlX6lPKLM4Ys/8E5AnAv1HLb2V+Huq26SRQQlIzRlMMHkor8v1Y8faeF1uscWlDhEgOEJC1uRQlYXM4+9yYKhSEm1pjN9Ok8d7CzrNby77sq0Dwvd8DAzpAtfwLZ+TQp5z0kVcoZ9zBjLUBehAKbd5X/iDC6pfn+mqiCFl9UMA3A8OFmmvK+Sl+S5Jt8t0nv/LwG+rgKE+svzoySCI9fhqet/1CsO2nIcJZfU6sts
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 10:53:54AM +0100, Michal Hocko wrote:
> From: Michal Hocko <mhocko@suse.com>
> 
> SVA device faults at the limit of a v1 memcg with the OOM killer
> disabled can leak a css reference, or cause a use-after-free of the
> memcg.
> 
> handle_mm_fault() enables the memcg OOM handling for FAULT_FLAG_USER, so
> a failed charge can leave a css reference in current->memcg_in_oom. On
> VM_FAULT_OOM the caller has to drop it in pagefault_out_of_memory(). But
> iommu_sva_handle_mm() sets the flag for faults that it handles in a
> kworker, and never makes that call. The pointer stays on the kworker,
> and fork copies it to usermode helpers without a reference:
> 
>     kworker                            usermode helper
>     =======                            ===============
>     iommu_sva_handle_mm()
>       memcg1_oom_prepare()
>         css_get()
>         current->memcg_in_oom = memcg
>     call_usermodehelper_exec_work()
>       dup_task_struct()
>                                        handle_mm_fault()
>                                          css_put()
>     iommu_sva_handle_mm()
>       handle_mm_fault()
>         css_put()
> 
> Fix this by explicitly avoid oom_disabled path for workers. This would
> simply fail the charge and bail out without triggering the oom killer
> same as if this happened outside of #PF handler.

Hi Michal, I hope you are doing well. Thank you for the fix!

This was a fun fix to review because I wasn't entirely familiar with how
v1 handles OOMs when the killer is disabled, so I got to learn about
this mechanism.

The fix looks good to me, thanks!
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

And I also reproduced the issue and saw that I would get a KASAN
slab-use-after-free before, but no such error with this patch applied.
I don't have easy access to real IOMMU or SVA devices, so I wrote a
module to exercise the path that you note in the commit. It just
mimics iommu_sva_handle_mm().
Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> Fixes: fc36479db74e ("iommu: Add a page fault handler")
> Cc: stable
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: Michal Hocko <mhocko@suse.com>
> ---
>  mm/memcontrol-v1.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
> index b7f286888507..f2391eea4e0d 100644
> --- a/mm/memcontrol-v1.c
> +++ b/mm/memcontrol-v1.c
> @@ -1100,7 +1100,8 @@ bool memcg1_oom_prepare(struct mem_cgroup *memcg, bool *locked)
>  	 * victim and then we have to bail out from the charge path.
>  	 */
>  	if (READ_ONCE(memcg->oom_kill_disable)) {
> -		if (current->in_user_fault) {
> +		if (current->in_user_fault &&
> +				!(current->flags & (PF_WQ_WORKER|PF_IO_WORKER))) {
>  			css_get(&memcg->css);
>  			current->memcg_in_oom = memcg;
>  		}
> -- 
> 2.56.1
> 
> 

