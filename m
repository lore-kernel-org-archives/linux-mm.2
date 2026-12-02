Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3373606A325
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jZxeUmry
Received: by kanga.kvack.org (Postfix)
	id D23E66B0603; Wed,  2 Dec 2026 11:39:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CD4186B0609; Wed,  2 Dec 2026 11:39:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BC93F6B0603; Wed,  2 Dec 2026 11:39:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8E73B6B0603
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:39:24 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E44B4403CD
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:39:23 +0000 (UTC)
X-FDA: 85499603406.07.8926FCE
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	by imf20.hostedemail.com (Postfix) with ESMTP id 1CA5F1C0008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:39:21 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jZxeUmry;
	spf=pass (imf20.hostedemail.com: domain of kayracizmeci@gmail.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=kayracizmeci@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796229562;
	b=qQTAzhZFXet592nLKnDyXDwB9TIojk5ruBKj1pb+t7mI7znN1NRXP5tTCrciOUyPWVWToC
	zDdyG2Bgj5nSI07Ano90Wr6nUbJaN+y5RNY6hsAxtAdI37ZFd3rtALQxnYSBeDgLEfFpDG
	MDrV4dY4sS76hzy60XZR01blW41fq5E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796229562;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/K7rUpkenmAvo/eeT23ErsqI2bYTK5In81KudoCgI74=;
	b=fdL5ydpqIlLeUDVoWCnnZXUXedkByP/OCzMAH+hEdQAkjPpixJJWHnzPaKc8XJdVVFwfEa
	xmkZe6sRa8z2qHQD33UYSaZSJAGIhWtK1pFu512aMlqluj9Ivfl5UjNgmuiYSC8iWML1pa
	ekcR+cZ9D2pR3P6AbE/F0lxv3pj5fUw=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jZxeUmry;
	spf=pass (imf20.hostedemail.com: domain of kayracizmeci@gmail.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=kayracizmeci@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb995ade6cso10801705e9.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 08:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229561; x=1796834361; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/K7rUpkenmAvo/eeT23ErsqI2bYTK5In81KudoCgI74=;
        b=jZxeUmryZYNeRcqamAEoPx4q3NdD7aLQO3HZXGkWJebwGYAoKtsmBSkmOEZVdsXcCH
         uFBDInDjSadrymXZ95OYFwCyGdlrmb/xQ83mr+ronGXRsNncl+WX4Uzc8otaEBrMbyG/
         FKo6+QDhrXrh0EDvouRmDjAnFSenxP0gYHR8gAlLuHGC6SWxs7huFGo9adYxZq6fxEks
         eNw8BJHCbwySu/6nWSyABYhwVMhkBUVdc/qoffCK9+w7Oa+vRygseUfVvuC0WSQdFz/U
         12qq8/8SsoLBzBk+uC8/LK/T8hy+Yy3Bwbb5GWZ42bHY9O+3OW/nnYnaPtjmRqP2j6zd
         8i6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229561; x=1796834361;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/K7rUpkenmAvo/eeT23ErsqI2bYTK5In81KudoCgI74=;
        b=f8KjrjKafQoay0V85Litz3+5Z2M2l/4Ex8+JjE6PgCCoGK1bfIFRbbL8DfdjnJoSHM
         XSiEYQ44MP8ZufH5F+qN0ElD5ySm+Q/H3NcdbZNL3lNXwp27RsSFqxP8XEMiltYr0cwq
         FLiAPybG18iIEo5h/ynTWcq0fBf6I6cuny0IRxA0Op/faa1xonvViol21HvsGZ97lPi+
         doz5DYqVELic0z0Bss7JyZUB0ZVBL0VKMYxLFniDeEP2KBN60G4sMpVpOF4CMim1Irsg
         OZ+puiHAxjgdRCXHseGKAG5Ye1wAji0uzTJuSNQ2WQVBh7C2pfbgHNRQ++kVO2cyU4xi
         zs/w==
X-Forwarded-Encrypted: i=1; AL+hErFgSiTPQlXYbr4wnIm8GGKUcuhQhPZBjbOMkZceDltJO2HoLjgZ+zFWLJvigusENbL3CKUgbZedcg==@kvack.org
X-Gm-Message-State: APuU4Z9KQ3Jgx4D9v+5W7rvPTF8Zz6hlf0n+xLZogHkQ0XoVWil0MmL0
	jnDJjIVl1KZkN88JExBl+zuQ8IzAIDTyRAQ3AF4MFg345SHbCrQg6p4v
X-Gm-Gg: AZFdTZdiwP37rcc+8bdCCo9v9RCtziiZf66B5JQ5YeiceH1422hYy/11U69029s+mjw
	JhIeWARrelj43OMTWTaJqtWo4dFZ3Boz9B44K8DndvuP7TyctIR5P7gLGQnMYZewVXa3XVLsNq0
	ypKcNVEQA0EpMhpK2ynSQTFTqq3V5v4nQpkJEHEP22BocEbi81t3FyI4lvQtsYAI4uaaH6Z6Dx8
	0GIbLDehlTIKAAercIjXGDAZLe65dZc6rzsTbSnQ/LfScD+FP5QPAJd7M4oZpJKCvn9rZsvx5UA
	RbbeVYD+mv8Nprw3zO4DXJkDQ1/bmEnulw/pEk+duI6o42juE9olHPhei9XmvsjAS3kt+2njw3d
	r+9DNXapy8Ued1EVYjq8Sn1knF+Vb9YK9URinPe52GUV8ayKFoPgmu584kUFWBDTknMvwl3GDrI
	M5wJPFDjFtqfhzsnrN6NYgwPMDBSibgngXjtHo9+4jSlfeLLK9rYLDVv1Hscpw0amYESUDWDRhv
	71qASA5GGyjUHhwW6i6cxuhbxxeVR74M/5fKIqZ28luQfR4I/mxYIJKvMxaGItiVPU1c5fTkC76
	fF3PGInrsfPAOeCVr4arHZbX/BdQfI83qXl2cw1Y2ug1sAJYoqnyDS0=
X-Received: by 2002:a05:600c:8210:b0:4bb:7ad8:99f2 with SMTP id 5b1f17b1804b1-4bb88785da4mr750732725e9.0.1796229560408;
        Wed, 02 Dec 2026 08:39:20 -0800 (PST)
Received: from scheduler.schedules ([85.100.65.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm1163172975e9.3.2026.12.02.08.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:39:19 -0800 (PST)
Date: Wed, 2 Dec 2026 19:39:16 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Peng Huang <penghuang@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [RFC PATCH v2 0/6] rwsem: priority boost for holders blocking
 high-priority waiters
Message-ID: <axA_8qPG-WBr9t0l@scheduler.schedules>
References: <20261201062738.1047159-1-penghuang@google.com>
 <aw8ixo21YMqkLQe9@scheduler.schedules>
 <20261201211018.41673-1-penghuang@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261201211018.41673-1-penghuang@google.com>
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1CA5F1C0008
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: d8qo9wuz3icbth9om1jyydt7r3tudaey
X-HE-Tag: 1796229561-555772
X-HE-Meta: U2FsdGVkX1/WRc7TJmz3RBymZr+EJGeiemXKO8HbFdw1tBHGKCCIWCWtYyOgRrLj9enO34+UEZMon2c1lKVXmzqzLnDKjHwnw7wRtWUshmEEiTvpZZ6O99Iiu/KorS4Ii2xk2ld2ezTGRFNOA3Jj9RZmhSEgh5NIPuue0H7e4IgF59NgDGuYIy/sJeVBwoUigxNX5+Fj/2LN1e3HUY7rYPGEEe5dCaWAKZlRjaj9cNsUunL9n4DmDqOyPTEbcCGUb/3KtrnRdu9EQLCGLPWEe1IV+7DX6HSwPlgE03uwtOzd3S56pW2dKgMhmUfa7RUHqqH6yBa7/fOA5dUeA2ab8/i9eIL0mCS1HBKn6XqZk1s0usX+6ed3tgSnSRdSB202MTmkcCfp9aGqKRrnsTHnE2GXxTs+JLVDc5pPw5V06wO8C53CzZs6UbSCE6cSFiI4H3rlyYbyNakFV3GuN7zHQRSn8S+xc6UaVncM0oOto2KxS7nyMvzAPE7zMT45nzDjmVLDnL0zc32pL5p3zvJkOknwUQ8CGPi/s51RPto7tB7grAYkzGn8VogRK4R4AkiIhDgaZAkZL6jOgB062j2ddMM+F3byFBNJkRd76DF+rDZ6aLMfmhJVa7RyQ/s4XM+NCMN5KfftD9JTSFcZqDxd9vrqIuBdU67KQMe0yoLBg2bwvwv/iFI3+N2CDY7r0jqbPPaFos/o8MlK9ZC+deKCXHCMBVxmxZ5qbY24WqbmlQPb1NFr4+AXRD0/8GFBTmnkQzXbI5244NzSGstnSRap4HRQ7laHn8nrmdhprzgg946yvwtUtOQR8C8IBCZAnU1bBTdGGCFgmDYdLZauODRMkWDggAwPk8BqaBfC2FhkJ+Oyxn2lWMvxlFVs79qZBYgVcWykFXfegAdTlBa7GCDB0iVOxE28flkkkwHE/XC3yGygNuLeax91ErRktMsKOhjOX8/eGvWiPtjr1PpG3Xz
 XvZaagW3
 LRyV0wnCs09EeYdH3k5dIfYzX4dnQV37BLgIWfK4v0s7XJo2NgVKQFKuYA60SiqmLcS0+1QqV7Y+PjkkmPmL837qO4tjKnnbmD4EHVYL9THZ5eEBPDUBNtdP1RNm4qP341Vmt/QUgKVsEPOeMNwoikK4cNVQ3QEizaLQ/uGM66YzNytMu6nDlllDlDNPIzl051pMGfjztMaOHN1X2N3saD+FXbbYqo045RQGg5pgWuxWGxJpJVmIgm4O7C39eEujzIt7Op47qY2L4HuZVs7Ngk/haZK7dqgcO7xLGg5myYVNZwrRUBtpPbyG/Iyp3i2ChHHUOxHuVeBSJ/6DpddarffLdoJhdXFli62Ygwd/6s4NZMRtHRjh7qWEF8jIKhtzpi4ogZdxgBfGsZ6paAZ5MKIBqIhKIxku/ccNCOCcFBi17tfJR31zgxdrsfBaiOQtJLy6oJvINBqPD/3oBzcd5GeBC5YuSqdp1kMdWuemdVeWLsdpWYAAP0UwZLyHI6pK1zv/xP5IDPRQoixjiUWcQxt2kbZMTpFzCkib0ZrwHNioZapGXaWcoUrgzqLthEiHYAkcNXv7oPElXu0OZo1rY4bZTPj4TVmyCugG70Mzl4ujgtMi/H9k+iqLlcQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 01:10:18PM -0800, Peng Huang wrote:
> On Tue, Dec 01, 2026 at 11:43:10PM +0300, Kayra Cizmeci wrote:
> > Even Proxy Exec. wouldn't help that much. You can't make a sleeping
> > task run earlier while it is sleeping.
> 
> Right, that's why it's under non-results.  This only helps when the
> holder is runnable and preempted, not blocked on I/O.
> 
> > But aside from that if we really want this, I think it would be better
> > to try to make this compatible with Proxy Exec. rather than
> > trying to implement a new mechanism, no :-)?
> 
> For writers I agree, once PE supports multi-rq and rwsems.  That's why
> I asked if we should leave writers to PE and only track readers.
> 
> For readers it's harder: there is no single owner pointer (sem->count
> only keeps a count) and multiple readers can run concurrently, so PE
> has no single owner to donate to.  And the series already works with
> CONFIG_SCHED_PROXY_EXEC=y.

Can't we select one of the readers as the owner?

> 
> Thanks,
> Peng

