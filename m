Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8559C606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 15:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=afmQD4VM
Received: by kanga.kvack.org (Postfix)
	id A33C26B0888; Thu, 10 Dec 2026 10:30:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A0B696B0889; Thu, 10 Dec 2026 10:30:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 920706B088A; Thu, 10 Dec 2026 10:30:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 29D2F6B0888
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:30:10 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B1F6512073A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:30:09 +0000 (UTC)
X-FDA: 85528459338.19.D7A5C8E
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	by imf05.hostedemail.com (Postfix) with ESMTP id 82AD8100013
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:30:07 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=afmQD4VM;
	spf=pass (imf05.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.48 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796916607;
	b=dMXC1PWEdxt88VaGixbt99fgwamKN65oO5va6G8j5utUn4y91gM7u0C6/XhooZEp1/kPwq
	tUuVGfzV/CBRYm4N0scaSovE5tnCU879PuMWidFpJeMmeGti0VpfEZvyKouYDa2zJeaKUa
	5iUf2WCb73BdSerHjU4MFcyjSBI/w1w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796916607;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/1Zfkcy9VbvevQMIxN5S3PMMjMgbZUqfbwfLAe2myrg=;
	b=RxWiHZuxPcYWSxGjHDfehn8r1KQ9uJqpKIiaiq9/rTgtxP6mOMIlNVo9jcsQyEK887Y1R3
	2NmUtjiaaxxgS8dtx622xDJ6D2fVwMVtudaek9SelYZwjrfCnpC+s0ORP5DeaZVy5567wx
	WpJFHpdEmDq6x1a56OpNe5bWVDYxxsk=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=afmQD4VM;
	spf=pass (imf05.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.48 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1954513f8f.2
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796916606; x=1797521406; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/1Zfkcy9VbvevQMIxN5S3PMMjMgbZUqfbwfLAe2myrg=;
        b=afmQD4VMlZB+iMJWSJKft8tXPQkcJWcqzC8FxeitLeZ7/VL99xAM+Ec/e5XS+7+uww
         Dr/gtQy14rJC5FCJ+325mSAgLosQaCpz8pTe1xRqKD1w1CA/1Gldt6NsIknKpT7uKFoN
         Fb6Nyct2if3R99P0WSODTWyf9u1CLR8mPGDdtziq77MKJ+/alZ7NBj2bO7bbtGeQ+z8v
         PK0szHOBtwOuuWlwscKgioAdWKARbAoaTfFePUXjHolKhQnJ70TfryW1nc5wRMew7PeE
         K/6NEbHoam5FORiurh46r02pGv6WnkDNuvvuirHXdXUJckCHA7fsPzOr/JX182nCGq0s
         OEYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916606; x=1797521406;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/1Zfkcy9VbvevQMIxN5S3PMMjMgbZUqfbwfLAe2myrg=;
        b=pZQjDNBNruJ+yREfy7dN9vVE08wznRfXrNx4WT5kRT8UnHSh+S4ziO68Hkxi3NQmSf
         VTsqyORUcNFlk+U76pT22wqUpw1GPA1jKbKUygiYC71Fp21YVOI9ui9geISNM02PhzAb
         W9fRmULEgDnyHPdHJxpIs3XEDcOcqVK0yaoSLGZ3WdEN5bfsd/MrmctgvYyhUS/5l5xN
         XrLrwNdhfKxs1U2a4U1J4ozO0HV7PMJFNDbxPbtrS7OpE9z9SS3DXro1nIQWQCtFErAc
         1IihoqaIdZv1hgT3EBAa3tXsXvLq8C/5j+Suwqp4s2NJbAiV9fWNo5sZXOyG6Ti3gwlF
         oRsw==
X-Forwarded-Encrypted: i=1; AL+hErHiZBDxap3wo2uu1kKTu+a7dCzLsNVdmejM40SFmrPYMNQbCKzkg67gTtJccEh3rBmowFsG2+0HOA==@kvack.org
X-Gm-Message-State: AB4q+uEE0HWnvIb2Cq8Ca1IBMzClkG8DzO0ToRehrt/HNg4sLAnyiH1V
	NNqqP0QJGxY1ZN0HHsnrk7C99IgmzHL/888UPuzuTjw+5mrQ80EHytSiJ2tGB7rX4zE=
X-Gm-Gg: AZFdTZer5asx8ixpZhhLL5xMinGKaavexAyjSLRhgsOgeQE5Way/Wi/oaKVDy3hAncv
	P+DULw/HFW5E38dFzLB/BODTVT3qRVX3mVrpCCQ47Li/R5OcbenQBsuHOk+Qva5IsFc/yaMafmr
	HcQ7C/c7uFKwskM9OTz83KjucUvy0oPW3Uzmztv7b6+aA/4mnwLujxFyuEj+PrcyCF/+Jw50t1a
	72M1kvxlmyH25ePMs4mNjy6lQ3A4GfXEYM0qDKdtNBxZf7OsQLsrU7bZG5o2RGRlMfoIYTpkJgS
	ghsVdm2vzy1/IIMnIHlaWIS7YOMeU7533FRho1SQ+//I0AxLHD9qsE7HJe6QZ9/i29tyvjSTUjd
	sPQqbA51yuYt3105fk20+RoJ+X+uSfY26I4WxdN6mxXdH/IefUmhLM38C3qv3olhj3qP3xuWl/v
	D26a7WF22DEPORH+59pMCRoVqRSRhQc4UIFGCaJXtZjKvucb2nCqSyDEa77tqpzCbhO7AzW4GAZ
	GbbEw7nmGrtRu9ilozprdrcSIHoUqCpePvpFoOpZidUC74vS9oF9QhXbc5bEmiNl3G79igOjEHJ
	IY4svrnxSfFhct9eqzLoW7EwdQ0ZduCY2036K9/jf0yM38b2cy64t4qONdELt5kU
X-Received: by 2002:a05:6000:2999:10b0:4b7:8363:682 with SMTP id ffacd0b85a97d-4e04adeb2a8mr8545692f8f.16.1796916605734;
        Thu, 10 Dec 2026 07:30:05 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be63ddsm11204943f8f.19.2026.12.10.07.30.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:30:05 -0800 (PST)
Date: Thu, 10 Dec 2026 16:30:04 +0100
From: Michal Hocko <mhocko@suse.com>
To: Chris Mason <mason@kernel.org>
Cc: akpm@linux-foundation.org, david@kernel.org, ljs@kernel.org,
	linux-mm@kvack.org, liam@infradead.org, vbabka@kernel.org,
	rppt@kernel.org, surenb@google.com, jannh@google.com,
	pfalcato@suse.de, shakeel.butt@linux.dev, oleg@redhat.com,
	kees@kernel.org, peterz@infradead.org, mingo@redhat.com,
	juri.lelli@redhat.com, vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com,
	x86@kernel.org, hpa@zytor.com, ning.sun@intel.com, ardb@kernel.org,
	ilias.apalodimas@linaro.org, tboot-devel@lists.sourceforge.net,
	linux-efi@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: make mm_count an atomic_long_t
Message-ID: <axrFfMK91_KV0HZm@tiehlicka>
References: <20261209214808.21440-1-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209214808.21440-1-mason@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 82AD8100013
X-Stat-Signature: 1ujugfebethqf5fe51xzykn8cbxn9cra
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796916607-189197
X-HE-Meta: U2FsdGVkX19LYUI2UdrcCM/89bu5mxvnW4eFjgsL4//SMU374g+xI9TtvRpJbn2xmREr9Xt4/Gt4jRVgMSAFrAPahh21yF6AO00AADeN4SEUPREMddfPxyldQjqF1xnGc9PzLZ5OfCQwKwEEeqDwTBFCTC8cooV5CNYFoTm8CjYFDSLnM3Ju59dPiAULqcw083+B78GOXB2kmGwEQgUWJ7Nr82mZTQOz0a2d1vw4gBRVgJVSkszintzcbUr8dy6AQWwSo5TaTsmjqaBbAXGOxKas5qwKSIp7F02/BO9MY5AH1BF5sTcXryGOhVg0r12tGt1HsHNAHuDtovoYJeMJy0+f+u1xdILbA8090JR2F5dem3Za2ikk2nnLhUX2Q/VY8fsMXYoBgQ3f10uIelwbaqH91cfxE2SD4KQ32v9S4H+Tcdj/H1me+ttXBxGkKtq4ZorHXKntXls2WLWqCTsKleYL1KfY9OLDkjNHzG5yH+vAFp2IEQUW7RLiJmSRk/910r4viE1NvU1vcIXUhNjv/1w2PXorhDs6mHs4rfUVVqFv7n4OBTN2M2J2cWcO1I6QYsH53J+UEnn31yqp5/5gPrNUKrlB9RcS2OYiQoxOmaIZ2DDcdzRTuQm6rpD98j+4zNObqv6+Na2WZkv8WNtnbbeCyvJshJZG4GbNE9vMkgZNyUjm+JsEB9k3pOwtaQEvqBXMQMjm3GxYo5QiuPIDH7hp2mfOYY9OmQrGd6cavIhl+q8cqQG0ddvmVGtQBAsKOD7uLekQe/lnrTqw89yQJFB51beFSeyzbvw7LVNozO4LwwH59ydWHY/G39LCb2fKyHXbtZQXj1KcUj0oeom1JZX/qx+lvRyCmPpXf7u2zd2aPiHzbP8ZtalVrxSTIjh/oc1BlfvLe9cRq0T1QXhr2FUM1UFKb+W9ZGKU6uGBDPxchpgtOlDxcque7XblQCw2FvP9iFwL+xMgZDv5vk/
 ng4uJ9DH
 AOu2/m/d89YMEZ7BnAaOtPdjioybLVDzo6wFo9knpKgtktEapjPEXRFOtQaiOhabs5QNxFdYxQGq2ueePDniZ8x6T8SJugo6KpFwi4GPKZtgbFCow/M/VOcuzdxpPo5zGuam8fhmooMkx5MIZFeYQCBIh77cySu9jnbMwTrHFChIbk5C1oHkbDKjGLNizQFo5L8nFYIYyBY8tVnk80oMJL4PDp8sTFg9MbGd39viYa9tiR0ZFtJXK+AJm1aVqK85+EOzn3kj5as0NMPPn6/cIr65RpV7toNBYA7/UK2dzx2CYhMEukEBZPh+zdOzukbN+w0eH5OQ9/mFHpLOMPJt2x4WPIQ79m9cQLB0cG+4/sn9ccqYHo8IB7w+QWd/oIHYzuv5U+Q6Y0p6gqIX23YeCqpPK0J3xGrzfYUobC5bP3+CToTopu+a/A9d0O/744X/YVu3lsGekOU6w+5B7bir45TDMmKAbncucqLltGXY7LaPS3k7Usicn+Wg+K5KVpbyLk6N4Ml2Qi3t928MFqPm0RtESNqUh1VY+ztR42TbQVCfjTwxDvyHzoAPWpvpexy4KRNyOM/soBEGG6nNETVa7UTxshQXtOsxRHIvvIWJ4+NJ/43rBJl28xu0U8CccgKl5LtGc6hXw+qk2w29xIoY2IrvIxxgQ/ynPGmty9HxhYZm06z/Z8533gwV09PFYdlqPdwZzzoQme/CLybe1RdiaHJaETQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 09-12-26 17:00:14, Chris Mason wrote:
> Once an mm_struct has more than 2^32 references, mmdrop() frees it
> while it's still in use.
> 
> mm_count is a 32-bit atomic_t that mmgrab() doesn't check for overflow.
> Files like /proc/<pid>/mem hold a reference to the mm while open:
> 
>     open 2^32 such files
>       proc_mem_open()
>         mmgrab()               /* mm_count wraps back to 1 */
>     close one of them
>       mem_release()
>         mmdrop()               /* mm_count drops to 0 */
>           __mmdrop()           /* frees the mm while it's in use */
> 
> The fix used here is to widen mm_count to 64 bits on 64-bit kernels.
> 
> Fixes: 6d08f2c71397 ("proc: make sure mem_open() doesn't pin the target's memory")
> Signed-off-by: Chris Mason <mason@kernel.org>

Acked-by: Michal Hocko <mhocko@suse.com>

> ---
> This is an AI generated fix, on top of v7.4-rc6.
> 
>  arch/x86/kernel/tboot.c    | 2 +-
>  drivers/firmware/efi/efi.c | 2 +-
>  fs/proc/task_nommu.c       | 4 ++--
>  include/linux/mm_types.h   | 5 ++++-
>  include/linux/sched/mm.h   | 8 ++++----
>  kernel/fork.c              | 2 +-
>  mm/debug.c                 | 4 ++--
>  mm/init-mm.c               | 2 +-
>  mm/mmap_lock.c             | 2 +-
>  mm/mmu_notifier.c          | 4 ++--
>  10 files changed, 19 insertions(+), 16 deletions(-)
> 
> diff --git a/arch/x86/kernel/tboot.c b/arch/x86/kernel/tboot.c
> index 46b8f1f16676e..f60bf3a606c70 100644
> --- a/arch/x86/kernel/tboot.c
> +++ b/arch/x86/kernel/tboot.c
> @@ -98,7 +98,7 @@ static struct mm_struct tboot_mm = {
>  	.mm_mt          = MTREE_INIT_EXT(mm_mt, MM_MT_FLAGS, tboot_mm.mmap_lock),
>  	.pgd            = swapper_pg_dir,
>  	.mm_users       = ATOMIC_INIT(2),
> -	.mm_count       = ATOMIC_INIT(1),
> +	.mm_count       = ATOMIC_LONG_INIT(1),
>  	.write_protect_seq = SEQCNT_ZERO(tboot_mm.write_protect_seq),
>  	MMAP_LOCK_INITIALIZER(init_mm)
>  	.page_table_lock =  __SPIN_LOCK_UNLOCKED(init_mm.page_table_lock),
> diff --git a/drivers/firmware/efi/efi.c b/drivers/firmware/efi/efi.c
> index 355d4cb0404e6..40c4df39a28be 100644
> --- a/drivers/firmware/efi/efi.c
> +++ b/drivers/firmware/efi/efi.c
> @@ -62,7 +62,7 @@ extern unsigned long primary_display_table;
>  struct mm_struct efi_mm = {
>  	.mm_mt			= MTREE_INIT_EXT(mm_mt, MM_MT_FLAGS, efi_mm.mmap_lock),
>  	.mm_users		= ATOMIC_INIT(2),
> -	.mm_count		= ATOMIC_INIT(1),
> +	.mm_count		= ATOMIC_LONG_INIT(1),
>  	.write_protect_seq      = SEQCNT_ZERO(efi_mm.write_protect_seq),
>  	MMAP_LOCK_INITIALIZER(efi_mm)
>  	.page_table_lock	= __SPIN_LOCK_UNLOCKED(efi_mm.page_table_lock),
> diff --git a/fs/proc/task_nommu.c b/fs/proc/task_nommu.c
> index d362919f4f688..6873040da5bac 100644
> --- a/fs/proc/task_nommu.c
> +++ b/fs/proc/task_nommu.c
> @@ -37,7 +37,7 @@ void task_mem(struct seq_file *m, struct mm_struct *mm)
>  			size = vma->vm_end - vma->vm_start;
>  		}
>  
> -		if (atomic_read(&mm->mm_count) > 1 ||
> +		if (atomic_long_read(&mm->mm_count) > 1 ||
>  		    is_nommu_shared_mapping(vma->vm_flags)) {
>  			sbytes += size;
>  		} else {
> @@ -47,7 +47,7 @@ void task_mem(struct seq_file *m, struct mm_struct *mm)
>  		}
>  	}
>  
> -	if (atomic_read(&mm->mm_count) > 1)
> +	if (atomic_long_read(&mm->mm_count) > 1)
>  		sbytes += kobjsize(mm);
>  	else
>  		bytes += kobjsize(mm);
> diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
> index 1ed35d258d2e3..8bed6e47bd1dc 100644
> --- a/include/linux/mm_types.h
> +++ b/include/linux/mm_types.h
> @@ -1224,8 +1224,11 @@ struct mm_struct {
>  			 *
>  			 * Use mmgrab()/mmdrop() to modify. When this drops to
>  			 * 0, the &struct mm_struct is freed.
> +			 *
> +			 * User space can take more references than fit in an
> +			 * int, for example by opening files in /proc/<pid>/.
>  			 */
> -			atomic_t mm_count;
> +			atomic_long_t mm_count;
>  		} ____cacheline_aligned_in_smp;
>  
>  		struct maple_tree mm_mt;
> diff --git a/include/linux/sched/mm.h b/include/linux/sched/mm.h
> index d7c6a942aa7e0..2e5ca2b4d61b4 100644
> --- a/include/linux/sched/mm.h
> +++ b/include/linux/sched/mm.h
> @@ -34,7 +34,7 @@ extern struct mm_struct *mm_alloc(void);
>   */
>  static inline void mmgrab(struct mm_struct *mm)
>  {
> -	atomic_inc(&mm->mm_count);
> +	atomic_long_inc(&mm->mm_count);
>  }
>  
>  static inline void smp_mb__after_mmgrab(void)
> @@ -47,11 +47,11 @@ extern void __mmdrop(struct mm_struct *mm);
>  static inline void mmdrop(struct mm_struct *mm)
>  {
>  	/*
> -	 * The implicit full barrier implied by atomic_dec_and_test() is
> +	 * The implicit full barrier implied by atomic_long_dec_and_test() is
>  	 * required by the membarrier system call before returning to
>  	 * user-space, after storing to rq->curr.
>  	 */
> -	if (unlikely(atomic_dec_and_test(&mm->mm_count)))
> +	if (unlikely(atomic_long_dec_and_test(&mm->mm_count)))
>  		__mmdrop(mm);
>  }
>  
> @@ -74,7 +74,7 @@ static inline void __mmdrop_delayed(struct rcu_head *rhp)
>  static inline void mmdrop_sched(struct mm_struct *mm)
>  {
>  	/* Provides a full memory barrier. See mmdrop() */
> -	if (atomic_dec_and_test(&mm->mm_count))
> +	if (atomic_long_dec_and_test(&mm->mm_count))
>  		call_rcu(&mm->delayed_drop, __mmdrop_delayed);
>  }
>  #else
> diff --git a/kernel/fork.c b/kernel/fork.c
> index 6d7ca36f26117..e49df08f2d133 100644
> --- a/kernel/fork.c
> +++ b/kernel/fork.c
> @@ -1076,7 +1076,7 @@ static struct mm_struct *mm_init(struct mm_struct *mm, struct task_struct *p)
>  	mt_init_flags(&mm->mm_mt, MM_MT_FLAGS);
>  	mt_set_external_lock(&mm->mm_mt, &mm->mmap_lock);
>  	atomic_set(&mm->mm_users, 1);
> -	atomic_set(&mm->mm_count, 1);
> +	atomic_long_set(&mm->mm_count, 1);
>  	seqcount_init(&mm->write_protect_seq);
>  	mmap_init_lock(mm);
>  	INIT_LIST_HEAD(&mm->mmlist);
> diff --git a/mm/debug.c b/mm/debug.c
> index 655e6bcc0e8d9..d000878154fec 100644
> --- a/mm/debug.c
> +++ b/mm/debug.c
> @@ -172,7 +172,7 @@ void dump_mm(const struct mm_struct *mm)
>  {
>  	pr_emerg("mm %px task_size %lu\n"
>  		"mmap_base %lu mmap_legacy_base %lu\n"
> -		"pgd %px mm_users %d mm_count %d pgtables_bytes %lu map_count %d\n"
> +		"pgd %px mm_users %d mm_count %ld pgtables_bytes %lu map_count %d\n"
>  		"hiwater_rss %lx hiwater_vm %lx total_vm %lx locked_vm %lx\n"
>  		"pinned_vm %llx data_vm %lx exec_vm %lx stack_vm %lx\n"
>  		"start_code %lx end_code %lx start_data %lx end_data %lx\n"
> @@ -198,7 +198,7 @@ void dump_mm(const struct mm_struct *mm)
>  		mm, mm->task_size,
>  		mm->mmap_base, mm->mmap_legacy_base,
>  		mm->pgd, atomic_read(&mm->mm_users),
> -		atomic_read(&mm->mm_count),
> +		atomic_long_read(&mm->mm_count),
>  		mm_pgtables_bytes(mm),
>  		mm->map_count,
>  		mm->hiwater_rss, mm->hiwater_vm, mm->total_vm, mm->locked_vm,
> diff --git a/mm/init-mm.c b/mm/init-mm.c
> index a1bb2c2d0284a..c48d3b1b0af65 100644
> --- a/mm/init-mm.c
> +++ b/mm/init-mm.c
> @@ -33,7 +33,7 @@ struct mm_struct init_mm = {
>  	.mm_mt		= MTREE_INIT_EXT(mm_mt, MM_MT_FLAGS, init_mm.mmap_lock),
>  	.pgd		= swapper_pg_dir,
>  	.mm_users	= ATOMIC_INIT(2),
> -	.mm_count	= ATOMIC_INIT(1),
> +	.mm_count	= ATOMIC_LONG_INIT(1),
>  	.write_protect_seq = SEQCNT_ZERO(init_mm.write_protect_seq),
>  	MMAP_LOCK_INITIALIZER(init_mm)
>  	.page_table_lock =  __SPIN_LOCK_UNLOCKED(init_mm.page_table_lock),
> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index 9f2c66df0a896..e569dfa2f8f21 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c
> @@ -569,7 +569,7 @@ static void mmdrop_async_fn(struct work_struct *work)
>  
>  void mmdrop_async(struct mm_struct *mm)
>  {
> -	if (unlikely(atomic_dec_and_test(&mm->mm_count))) {
> +	if (unlikely(atomic_long_dec_and_test(&mm->mm_count))) {
>  		INIT_WORK(&mm->async_put_work, mmdrop_async_fn);
>  		schedule_work(&mm->async_put_work);
>  	}
> diff --git a/mm/mmu_notifier.c b/mm/mmu_notifier.c
> index a7bae5de5fedc..dbd179630bc86 100644
> --- a/mm/mmu_notifier.c
> +++ b/mm/mmu_notifier.c
> @@ -852,7 +852,7 @@ void __mmu_notifier_subscriptions_destroy(struct mm_struct *mm)
>  void mmu_notifier_unregister(struct mmu_notifier *subscription,
>  			     struct mm_struct *mm)
>  {
> -	BUG_ON(atomic_read(&mm->mm_count) <= 0);
> +	BUG_ON(atomic_long_read(&mm->mm_count) <= 0);
>  
>  	if (!hlist_unhashed(&subscription->hlist)) {
>  		/*
> @@ -885,7 +885,7 @@ void mmu_notifier_unregister(struct mmu_notifier *subscription,
>  	 */
>  	synchronize_srcu(&srcu);
>  
> -	BUG_ON(atomic_read(&mm->mm_count) <= 0);
> +	BUG_ON(atomic_long_read(&mm->mm_count) <= 0);
>  
>  	mmdrop(mm);
>  }
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364

-- 
Michal Hocko
SUSE Labs

