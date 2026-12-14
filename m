Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC991606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 13:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Lk6AjE7U
Received: by kanga.kvack.org (Postfix)
	id DE03D6B05B6; Mon, 14 Dec 2026 08:37:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB7636B05B7; Mon, 14 Dec 2026 08:37:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CCCF96B05B8; Mon, 14 Dec 2026 08:37:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5C7436B05B6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:37:48 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A5ADCC0391
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:37:47 +0000 (UTC)
X-FDA: 85542691374.15.1F5B26E
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	by imf14.hostedemail.com (Postfix) with ESMTP id 8B9A710001B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:37:45 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=Lk6AjE7U;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf14.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.52 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797255465;
	b=7nOjb5qsN+bvNq2T1kAvcUlHgB21dKMpB5dA+DGVuEkLXiHWNsfCr8LoVdvE9mVKYD0A0S
	HD3+R1jbS8DqyhLIaHoudurVPsAsCHPKctTqA7g09J+3kgRiABqhNp8CCtbRjmYJMF5R7H
	tRbk+i7izZL9JaSc1YKQCYYG++cMy2Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797255465;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RQWuwQLiMs3u/Q7tUmue5iAVCFrogcZdTxbOP+r8zj8=;
	b=IryuY2r1PqhVEw1GVvbPTj8qn6SDrSvfvFRWUDlnWcXFCZHaZQQIThsC0odBnyiKqJqMKW
	+C+gvoloCdDsBHh1vipDlhy5DJOB8WfWYye68KmCvoMC3kWi59OfO+xFje6tMHO8a1pcOA
	IfyL2+1SG+0XD7k6eAWJ7wcMnzIXDrQ=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=Lk6AjE7U;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf14.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.52 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so2460255f8f.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797255464; x=1797860264; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RQWuwQLiMs3u/Q7tUmue5iAVCFrogcZdTxbOP+r8zj8=;
        b=Lk6AjE7U/oHXBJrMPs6BActiurBhps66PJRXnw4om6oAhQx8IhRaMNXva2FYD5qETu
         jfZ9OYNinTLlvl/l7L908b14QWnaZSZGjkvMTettwJhSEJabnwTpuKnYvAQUQIfIWN8b
         2cl3eOdlRJXeBLVb9dw2gA0lDXIrwW7CNyu0sbnDgMp/0RVwi1JrarOa/LuE1hpUcq29
         jb/bP0vYVpK9mmfUyziNqBL5ofaFFrrOXAmQjQAbxeB1siP9xZF2QaBYqkEaeAJoWFg1
         nTtgLHSzwcOri9N5OfrbB97BW+b/il5YlrYbvb1/sj6ixx5vWEc6JRnxcmUuBGo4/Nmd
         IviA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255464; x=1797860264;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RQWuwQLiMs3u/Q7tUmue5iAVCFrogcZdTxbOP+r8zj8=;
        b=k9bpDorRfuMoRIYCsVfCUsLBBZAQBaFLVdqxAfJnmYLB3yO5Sd+bPoYBd9+AE5lJNs
         kWPssslY4VDagTlocfA4DPR3yPM7mf+agBeGcCPnL5Zb2LPwRPJrmAa3LqO7WW9GUV6U
         6k3KbCWtACecGRK6Qx+fe3Xe9FQ0kxzF8u14f48PZZ5eZWLSA2XqQ5I58YT29aYV4KZN
         rBRfgMHn1mn5npRs1oeIdz69RPMFjcHPprvDc1qTWN92HpO+5PbSwwl4HCuDTQ5XERcz
         xt5SxUfZbEW7gORicil+GejsmlH5akcawjpVUer6xW2mWbt7LEO7W2w0tHkulnoQbGs3
         6AkQ==
X-Forwarded-Encrypted: i=1; AL+hErEX3f/kPTvZ5bpKpWWYFAkl+IUxsrdqiocNpzt4DcF2VgKwbToBJWz+dP0bIM6w8vWu85g+fXVl5A==@kvack.org
X-Gm-Message-State: AB4q+uGpoQzPQsq62Hh3RVrT/YQABez1wxKZKnz3HzkSmQZan1SN4Wrg
	k/19ldqHY9kSTLQqjnxWBNEfoQpZehcBfIfCEJIv5t5aJ8yjZYG3Ef53rEX6Nyar6vM=
X-Gm-Gg: AZFdTZc5rvfN3eqrSy0eRxkMsYvbOP+ka51dQyniUYrW9sUne60AdfIvUz2JrJ9cOVa
	OenfZnSt7giCihVz3E5aY7GxHeCMpXAAbooWk5oKnNbc8JIaZMhkWexYQA7RAMujCdwaYFVTfVa
	qJhZeXip0nnKlguw/AGtj43v2ojPxVocbGvTihar88I56Aw/zYyJho/ao07cKAvuwDYQ0903NT1
	ShWEqkhfu27jDw5Fh7HX/GjVk6ZcZeeApic/AWQ9AtgU1cNye2EGMJ8s3iGbwylC6pfW3RL6BeA
	uepXUQiR2c9ym6qMu/aawTu58tasPae5ITIWIRyu36slkILX8bF8q8akRx38jxYydeXTetH+0KT
	TWNzIlgiDHup6QzhK1ZNoi+vR12Nahfb6G4T5OTDy0QDIWkOexXN46CAzJLTSy99ibjN99ag0Ay
	5b/ziLBvmDPFD1UymDlkZh67ve5CqL3maoAbo35/VBi64f1kZsTKwKo+h4fB5qY4HN6iz2iJblZ
	z40UCVWadIva/oa4dumT20wVFUEhdd1hHUUx3HLrGZJYf1Gb5+gwBG+N+LSHATK5j5/LfwsMPS0
	/KHmlU7/Kssa96zUzV59S7n8uQ6eR7S6b4VKqrd7HvkP
X-Received: by 2002:a5d:5885:0:b0:48e:3767:d885 with SMTP id ffacd0b85a97d-4e4e884b32amr10791003f8f.53.1797255463920;
        Mon, 14 Dec 2026 05:37:43 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d643d9dsm9811464f8f.55.2026.12.14.05.37.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:37:43 -0800 (PST)
Date: Mon, 14 Dec 2026 14:37:42 +0100
From: Michal Hocko <mhocko@suse.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v3] mm, oom: move MMF_OOM_SKIP after page table releasing
 in exit_mmap
Message-ID: <ax_xJnHLUyv84FSp@tiehlicka>
References: <20261202212147.379270-1-mhocko@kernel.org>
 <20261204090827.568530-1-mhocko@kernel.org>
 <sashiko-outbox-251335@kernel.org>
 <axbF1lkAO8Fo8bq-@tiehlicka>
 <4dcd0d1a-808b-4822-8fab-411fcbae8d67@paulmck-laptop>
 <axqbXhKs7_IlQuqb@tiehlicka>
 <dc25a189-620b-4a4b-99de-320fc705c56e@paulmck-laptop>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <dc25a189-620b-4a4b-99de-320fc705c56e@paulmck-laptop>
X-Rspamd-Queue-Id: 8B9A710001B
X-Stat-Signature: h11sg3hi17o97mfsmhadk5akxs5kmmn8
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797255465-809813
X-HE-Meta: U2FsdGVkX1/swx8IEWOYd1+o9i/jFwCPLfSZ5efkjIXiOw41sxytnSUuwdRPjwQyenWGjJdb6HeeBCLN0hl4No3qBjEGGudcsA0QoD2N6mA8MbiIPcQjdagzbfqcXO3u4Am3qlplY4PaO3UMgcJIVL1dKQ2to8I7+ggaB/H6qkrzrlJa+jSHP/nsREs95CMJvJMkDI0ibceBS36VtJ0qY8Aoa+FZVJ4yUT9FC8QujQMpzdZ1vZvOB/gxf9B+uvAkeQa72anqzd6xyD0NTyB902TswUHTi5C/VBw0QT4VF+iY1tQkc4ldjXlLi5draTZSw2CZ+5G/YkcIKOIwryDo7E+ftxoNOvnvCHqdDPsonMFVtfiKLMbANzwt121a+JUbdhv1thgho+UOqJ80KSZ2at1tlFgAnm0Y51mtzLLjGct/5UkQCP4l0EJQtSd0IJQivf02p9kH6targHXPN5u39uPvgBQbKbDn0h7kqUO5VspiUwcEd2akyZKnv19rNTh4CyJw8KyCebqkPu6ep15K5FxMSHjKc6OIbtpUl9eF0UaFwWDHw3nCvXWpbBUmRg0ilOFz1L17NaE5nZ2IePnJ2UV1sNbjA69+4oHKi8YkPPrrYNhyCIyiw1Pnogr+RsMx9NuT1U+ZJUgzxe9CFG+Bq3LLfDp3WKBvc8GtO29vSxiVgjUaQGso+KWmm80fKh5vMgld22QbmsqxU+IwX5pwZvPvhF66MjybFHAnafK3xThuAwL2AICOgrplL98WjWDGqbW7MBiDlXkFO3nEwXTBTPKlocReXvhJRdNoAQWKW9HtFVL39SZVb+GNTcUwcPi1882ORYVpv7tjMeEGWCJ+NYCdegT/JmqVm4Nc5oteMhEtLyzqMVyT2tnxw+d+wWYg5lSf+CzDusE0kyojFiGpfMUA1UyJVkA4M2fof1q/4TdEYbE+JxTee0/x+i4zbV34eG9960fBSbvJm1Za2gr
 gYSejJ05
 x4l8FTmYQQ07qWcX4jv4U2Pje5QbleQ8u4QUuaovPp8n9dFZivhXNzitou+CDyt2ySwNO5pTINNKaSs9YkhmEgKHdsA9lbuy+P6XW4kQNctYnYU1RMbASiajvWz+gw8u8LxqvDSLnDphIuan1BAChG2+6wSdSrGebfI4yBR0D2onAfdVX137XD7KqErc1v/Oa3dtoLtvegiGtgLOeb/cXx6EeyQRWFsfpEa8GeyvUu8/x1f/9Gj981MPWw9NvOSmdy4dWa5/hiNhXShWvIzULNTi4vk2MQWDa8KctmvNfQwlsTvxiuyNFfHm3X2lk7D7mnFQqe41g4sWJk8GVg5eVspK/g6vOkOVoQlgNj3AQK9ksyW2PA97hzhJ+yZGQp4kbB2ewJipu9/ygoR/pEDSEpEeKSlmCCdmh6cA6n08VVpjIUe4slTGkXk6zZxSmrGfLxuYt13zGLIoZS/0MAUcr2ef0ylIqVt2g0slLdTfi8dUVccCJ4AbopW/fq78z/8sGWZFCi1H9ULQqcgZpygEG4fUHsCvmIuXFjGiu/5GSgPXIiG36MbbaHamu+lOR0XWGjRQCMySwsRy3lkz/gyfjH3WOA39CZcphuU96FJwnM+87eCH78PJPCPjwFg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 10-12-26 09:34:46, Paul E. McKenney wrote:
[...]
> > > Also, please look carefully at the rcu_barrier_throttled() function.
> > > Is its brand of throttling really what you want in this case?  What
> > > it does is:
> > > 
> > > o	Loop until it has been 1/16th of a second since the last start
> > > 	of a throttled rcu_barrier() and this task successfully updated
> > > 	the start-of-throttled-rcu_barrier() time.
> > > 
> > > o	Each pass through the loop waits 1/16th of a second, then checks
> > > 	to see if some other call to rcu_barrier_throttled() invoked and
> > > 	completed rcu_barrier() in the meantime.  If this check passes,
> > > 	the rcu_barrier_throttled() does an early exit.
> > > 
> > > o	Upon exit from the loop, rcu_barrier_throttled() invokes
> > > 	rcu_barrier() and returns.
> > 
> > OK, thanks for the clarification. It seems to be overdoing for what I
> > really need here. Especially for the group kill I would be more than
> > fine to wait for the first batch of rcu callbacks. This should free up
> > just enough to not worry about delayed frees anymore. The problem is
> > that I have not enough information to make that decision at that time.
> > 
> > So is plain rcu_barrier acceptable considering that in a group kill
> > situation it might hit many tasks at the same time?
> 
> It should be fine.
> 
> And if we do hit scalability problems, we can apply the same techniques
> that we currently use for synchronize_rcu() scalability.

Thanks a lot Paul, I will use rcu_barrier then.
-- 
Michal Hocko
SUSE Labs

