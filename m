Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65DAA606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=ZBqAVd8s
Received: by kanga.kvack.org (Postfix)
	id 6A1616B05B0; Wed,  9 Dec 2026 09:49:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6524D6B05B2; Wed,  9 Dec 2026 09:49:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5417D6B05B4; Wed,  9 Dec 2026 09:49:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id EB6B56B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:49:44 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 076171202CF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:49:44 +0000 (UTC)
X-FDA: 85524728688.19.2F4C9FE
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	by imf20.hostedemail.com (Postfix) with ESMTP id 0C88B1C0004
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:49:41 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=ziepe.ca header.s=google header.b=ZBqAVd8s;
	dmarc=none;
	spf=pass (imf20.hostedemail.com: domain of jgg@ziepe.ca designates 209.85.160.169 as permitted sender) smtp.mailfrom=jgg@ziepe.ca
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796827782;
	b=dxdg0TN3sT0jHYKpGccp06cj9MfOQpCpEzkF63QW75hJY5HOfulhc1+k8bglw/ibjQuNDA
	MzGMnBc+RtfGXFsxfB7qHtiG1rL+nz50S9JK1BLxLEfLqE2xDrxsG9L3UhGCSxUI6cqcyV
	pnD9fsth+ySZoRigYKudUiwB2qyi7+4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796827782;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V2cnjaWcxYm6KG2QlZT7fFHWDO/aT1cW6tBqZ9dqrC4=;
	b=BEzrMndElZKqNXl363WmGMew66GRvcBoen9caDTegwKFKVe0NQstEcnuXpHUpd1/gKzmN4
	cpH+R+ritHKbqK8ReRLUiOgCkHF3Su9muvIIAUSNIdtC7PdW7O4f7awJI7zJEAuCEfFBE0
	CKfJZ6Jq8wAEuZx4jfB8j6KbGBIY03I=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=ziepe.ca header.s=google header.b=ZBqAVd8s;
	dmarc=none;
	spf=pass (imf20.hostedemail.com: domain of jgg@ziepe.ca designates 209.85.160.169 as permitted sender) smtp.mailfrom=jgg@ziepe.ca
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55c38cdd5b7so9665121cf.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 06:49:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796827781; x=1797432581; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V2cnjaWcxYm6KG2QlZT7fFHWDO/aT1cW6tBqZ9dqrC4=;
        b=ZBqAVd8somgdd6opxK8ZBJUXK7ZeN4emhxhsYsPgtQroLnaEzNDGtQXh8qTz/W/hcb
         Wu5Cgbaet5TzsS3pZuylXmszaLUAiqL+v3/DH4hThnqUOGZsbvrSxSWS2SDCsYJ70NOo
         s3Ma5tsStGlvYWqOF7Fe5xdojALzpUKKxaXzspPR4xGU4M8YL2ooX96c+L+5DJnVn6dI
         cxQ7lhpWyf8qNXR8p1lEYYGbKQ8yg3MoEJlpl9jVOSDa7W2J/vn+IGS0yMWklQRLxEYu
         pePsuQyiqUlfXk9ify9T3clDne2fma86LACOY6yIUKO3XzGH2P9njqTRUf7kSlV/1Xyl
         Bu8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827781; x=1797432581;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V2cnjaWcxYm6KG2QlZT7fFHWDO/aT1cW6tBqZ9dqrC4=;
        b=GsSbNZsJCxLYPWQf+H4EFAe7vlJhAfKJpo/PGaID29F+IwnkuMrYb7V9mUHNzfISNl
         YevU29IkbJW407j5IKJYcJ7Pw1ElWCBsKv9zz16KUvs+WOSexZv/cP9XSnenlvQ5Wlrp
         4bFHtr3LR308wicKdpX7nfnoupryFAgatUICoez80MLXOwoeJ+swSeAH7ydLVxjG9wna
         yJFnWul+0wAB366xRJJORrRCJPJNXlEB1ejwYlsdR+EgyJOpj0A9qV1ISIxv5RKsjNLR
         DIBIWGKLAUml/xNA0sDRSZjw+iEfDzWgUJzpSxyy1kUaFzEm1go8kPo9FsILAB1WqSc9
         G7pQ==
X-Forwarded-Encrypted: i=1; AL+hErHhZ425IxqSk1TOuH/q5W9CUcNeEZl4AcAl/YBs9RcaNoBaRDlNsMyS3gy9bgGUl1XpM25nekU3yw==@kvack.org
X-Gm-Message-State: APuU4Z/nQ2MJGwDV8/z4TGSCLFOTjGyuF0Vqr9S+MHKOqrGX0dHUCvQz
	8JzQcFIID9idqYirtCbvMis5CxP4OxR9hIxnSDtZQcfs1AVZFMracP7ZdupNs1l2kuk=
X-Gm-Gg: AZFdTZeHQ021s2Vk4RKHPbJLICktaXVs8rdI5NHEjN+YHowcovNU/DAE7nS0iejGXfr
	LUe0UcHSmhbdPH10/JkNMlKL7xplceisu1R3i7FYG5pBS7hjasd2QLv6fiIZ9v4soO5pR4q4cAk
	dUR79hXucvCcn3cfmARAzJ2k2020WmbhB1mOiNu9vj04x3f9jM7aFecLDldvwqfp25r6Fqk9Kex
	fG9pinYYSLOc7nM3pT+qLmKMrECMZUhRCZ0u1OiOL95rXXUIDIga+h0Gn9p9n92Zba/DLutdA2j
	feXei1rp6+pJY/H0DAxO3qSczVBgUIABmu6Oe9M1lGm40xUBzspaKcA6KWFTGQrDyL2QPlSw2rk
	0yc+fdPqwXC4OW3GYCoPrn+fITqf+21Jo/AQQFLNcr+pgGHJ7rqiRP/nbrCPsxa789GPyNfo9kZ
	j70QjPb4FXPhAU9LXbQlBoe8c5vwDT1eri7CkC/dcdoN33ML/CcDo+z1c2VmC/HJK+psje4lwiC
	W42I2V7MWVj4ciEX37Azpjmvh45q7sCAugTU4+kikRXd8WwtVVW22UaTKlR7/ejKyLkEMlkoLAN
	27z+yq/LJzZp65H89NaU1KAuXC5+D/2JLt/Vk/SQGO3h01Ucx+5w4XxUH9Kb7eyShL8PgQbeFHX
	fBggcpDR9
X-Received: by 2002:ac8:5d4d:0:b0:55d:bcec:fd23 with SMTP id d75a77b69052e-55e7d93f207mr40535451cf.10.1796827780990;
        Wed, 09 Dec 2026 06:49:40 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c4a1a34sm22899731cf.24.2026.12.09.06.49.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:49:40 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbIzD-000000074Sd-20Yf;
	Wed, 09 Dec 2026 10:49:39 -0400
Date: Wed, 9 Dec 2026 10:49:39 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Pranjal Shrivastava <praan@google.com>
Cc: Mostafa Saleh <smostafa@google.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Daniel Mentz <danielmentz@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Logan Odell <loganodell@google.com>, iommu@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/5] iommupt: Introduce IO page table shrinker
Message-ID: <20261209144939.GD1074888@ziepe.ca>
References: <20261001230219.818128-1-praan@google.com>
 <20261002150844.GC3481470@ziepe.ca>
 <asMuigioXmHZmjO2@google.com>
 <avG97sxE2NFZFtvE@google.com>
 <20261109145250.GO663069@ziepe.ca>
 <aw2Xw-YHULUaP3Iy@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw2Xw-YHULUaP3Iy@google.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: jrd8hg77yhbz5ku1sugo1cia5p5hyubx
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0C88B1C0004
X-HE-Tag: 1796827781-163645
X-HE-Meta: U2FsdGVkX186m3QE226cgcZmTOpcCkPJm6s9KTFQUgrFKjYJsmS8gchpB+6WPAugRvGd7MeLbCNYN6pAi9bCsqURja3Fg8iGU2PXp/OB7PPRFZ5iW7nKZk0fJ7N8rOwaQSfAHxmuIXmDqJCN8GwI5tcQ0rUDk07BupON8KYf28+OfqlvqwkS0EAtQ4TbLv8dir7J2e6l0hob+t8bpCB75Vkbu6d4XTTDAotX7jUZ0f+3/Zf64I/kIDfR3d7Sd5/Bc1jHouykDnI0CwxE7CVV/d0g7KX0EToKwq8qmic9gSLTpZewaRGsTAJ8ZG/oeNtK+2A8eDOS/pTcQe43bvgw52GgrtIK3FALCUuB5AzYxs017qBgqfLQsNj1UeklvkOOuxHyAVYSL95VY7twDEf4/aSX3v0nmWwmajIRMZ6Id/3zbpmRzf2ZjKJOYLVlki5QNoZubizepi5kO3FHVkL28hBHZ/eoceoLm1bg1gQwQ4DUDc0lgTkA/4d+Tjh9aUJ0rSweT9Rweil9mqyPpnc6skF3bK7UcHKKm0RR4OzFy1MFjAEf1SJfufeO9zIiVu9X2MQVUe/Fx2MIIL7lHF6kx6pitdvqW1s/K3hqq2Btwyq3VIk89whH9cn+QkCMIC/+1e690B/I1vDvoMU+xRgZ4XqXbNXMqJ6N+kcGiIcNjuZLDYAk62jpg4+jEgTXMQ8i5s+hD6HrQsBhXaYS5kLOvptGMONAAheIbJF5nGUxXULlaPFS5PBYhCeeos8OqGstoCV1pjDbMImNNCE7+gwQr4vEHiCK3xv+5Z1QAEigX4FJU/33n8ZV3nYQfBGJ8XwsMUYXrR8WWKAydr/WAF+gqCNfYmF0SOmhNQfT3wruUFpIfr8BmOgwg1N0r106HtZs3Hl5+dAcoWWedbABopw52MM7AInobpTXXacn7lnOVXrl81xHdVHOwnXtRrxP4HrM5a2peRmm8G3+gA1gsb1
 58BQcLt9
 liYkpNMHWPruLdRAHZPElgyLMPH2wNmCqvntF+hnUJMRrRw/iVoVkKTHAyV+IXApL6RtUWfnyJvzYquj+FI9v5winU1Pi8Ltg4VwzAukzq18xb2VugmL83fveXXAAOTJxdMDvWujUjJvtBltSO/Hp+bvJn6l4z1CA73BZ93BbpmwUVHl+Kgqchh1yFGSwrTFvTB1zeEM/tj7FvZjXgIqJfw+fXO6UubM6gnvyUPGyMxn+/MLEUANAVFiGVx6cLEtxaTJWB+x7GtCP98QFn90VqY3cvF/O8YTetaNa3JPnUv1YXROE49g4r9M7aPNs7YCjsqC84N+nz25mQ3fTEvm67dR/7NTd20EMD6ReUsK0rlJCKFaGMIWkU4LViTuUQKx1Ezu861ZCcOor4i2l/m8nJ1L4K3RM6QbbVomaz+w5Pwtg0ylhkBAut/nzP3QLEa7ENwtOIgu9u55HAiRpKqcwcg0KLg0v3eBJDA1CFxxDv1vMpI6DrscIbJw6klwgSSOPrPCcTnTkdHtndvz9zhil41Bhgg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 03:35:31PM +0000, Pranjal Shrivastava wrote:
> On Mon, Nov 09, 2026 at 10:52:50AM -0400, Jason Gunthorpe wrote:
> > On Mon, Nov 09, 2026 at 12:34:54PM +0000, Mostafa Saleh wrote:
> > 
> > > I believe there is a value in supporting other users beyond IOMMUFD/VFIO
> > > (eg. DMA domains) or even outside of iommupt, I haven't investigated this,
> > > but it's worth looking into either integrating the "iommupt clean(gap)"
> > > idea in the IOVA allocator or more generally rely on refcounting +
> > > shrinker (or other method).
> > 
> > The main point is to avoid the refcounting because that is going to be a
> > perf negative for everyone..
> > 
> 
> IIUC, we are also wanting to avoid refcounting for observability, right?

Yes, I think we can lock and count just fine for that purpose. A new
iommufd ioctl to query what is under an IOVA range would be
appropriate.

We don't need to maintain live counters, IMHO.

Jason

