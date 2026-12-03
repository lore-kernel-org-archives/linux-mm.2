Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0356A606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=eCKMTzgT
Received: by kanga.kvack.org (Postfix)
	id CB59C6B05B9; Thu,  3 Dec 2026 09:03:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C655B6B05C5; Thu,  3 Dec 2026 09:03:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B7AF16B05C6; Thu,  3 Dec 2026 09:03:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8F1DD6B05B9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:03:28 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 157F8A82DD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:03:28 +0000 (UTC)
X-FDA: 85502839296.22.47AA513
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	by imf04.hostedemail.com (Postfix) with ESMTP id 0E11F40015
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:03:25 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=hammerspace.com header.s=google header.b=eCKMTzgT;
	dmarc=pass (policy=quarantine) header.from=hammerspace.com;
	spf=pass (imf04.hostedemail.com: domain of mike.snitzer@hammerspace.com designates 209.85.160.177 as permitted sender) smtp.mailfrom=mike.snitzer@hammerspace.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796306606;
	b=AA0mivoQIoPpSFnbBHjUTytZOo/NNHZA5ITS42VMkqbcyOb/JiInH7uqRAR8XfF49dgD8B
	Dqu81LvpynC6ja6zvX+ZjgptZdtMEAfLcf1FYzN+baTYLrkqmhBypSQx9lsrSYcufegipR
	xAfpPSIaj4fo7stvG22wtayUoVp94ns=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796306606;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WpwuxYm9sfLTuKfDOjDJA04M0fMlLrtg05FIONYQMAs=;
	b=Ivk5fE3N1GwTmeFKzaFhzv4TcVq4SSWNDPlG81nLYtNBcBvcxbYx4OMH4sLGGy8Dlkoybb
	bPEA1dNVLzkShHvIoXEJflORC3ijAHPqUh/kHz0U8K0eOnS9MbEKpJldAQPWcYE3T72+kN
	CjXc0TBFPIIkl9wom7DJsNewmYBZVGA=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=hammerspace.com header.s=google header.b=eCKMTzgT;
	dmarc=pass (policy=quarantine) header.from=hammerspace.com;
	spf=pass (imf04.hostedemail.com: domain of mike.snitzer@hammerspace.com designates 209.85.160.177 as permitted sender) smtp.mailfrom=mike.snitzer@hammerspace.com
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5430f70c827so165332941cf.2
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 06:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796306605; x=1796911405; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WpwuxYm9sfLTuKfDOjDJA04M0fMlLrtg05FIONYQMAs=;
        b=eCKMTzgTyqoGsoYl6AOfLXrI3p5ODdeTuSMr+HO4vUOg0sMtcjzd+tNGYf1WIoTgKP
         4xEeIotaHl8IapVBnV4T1VCjxX6lJjjkztwbB2ljecepWjF75tSpp16EPet+ACeyc5KP
         FKIBe01HC8Au9hXTAj5d4PQ6ByTNHm3cYWaXyb4iDduBBKde4daDt4IGGG6I7zJiPeOu
         YjCroguP0ly0YfHDhKMZpmnIK5UbAPQx150MGOH+CAXKwkoxhH4a1vf86nIQFxkGLCSA
         HamxeHzhCqM4VAPzoM5FWr445RFVEx0usjPoSvRVm9pwYfaTUeerBlpaAnmoDTGH/vST
         8Lhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306605; x=1796911405;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WpwuxYm9sfLTuKfDOjDJA04M0fMlLrtg05FIONYQMAs=;
        b=KYoferPyZIwn9WmrcMJNHu8WM7ft6krfcp5H4/Js/Krfwmq0rnkyoLG41VS6MQqjK8
         z1gTCaFCB6gfbKfkldxZfrEQ7hJkYz5SxjUVWAP079mclocDNgXVZ1PsD/k8hxi9cduV
         6ZHNuDuGe1b+Dd2MXIbmjD59g3PnjRh/2xVQAOsaBAII3blwcQlt+yU0g94OkzSjzTJZ
         FulTJbsBvI4D9V/qO0Aqwq1ayyaNcswHBlaTx0yMJmK1S4KSGolDv9vfy+3jQVoJDNLk
         stLLlSN28chI6N28mjlc5hCe9NoQwKxVQ6tGbZgWnscCovIDa/KLWBpt0RBsotrDjibm
         Fu5A==
X-Forwarded-Encrypted: i=1; AL+hErGo5EL80AQBdUhXe/nMDtOd48o2w5x0dwwPb0IdQS9++PeL+VEr/vAvLigSpE6P9z5dDusnHy6YEg==@kvack.org
X-Gm-Message-State: APuU4Z/mYXFu0PQbfchQJJlyrLlkvHJjlxBa2uk9aOfeDDkN4y7/BeR2
	bHYTDgs5RABJsI2FKaaAFYp2M1M27BLwSYQ9PP3pGDPeThokUAl5QFFyqf3wPPa1Yx8=
X-Gm-Gg: AZFdTZerpaXXHD4VtjZmfM8Set2oxauGpteDAiDq02yJxt5H9bRWa91oPvXKIFJdWcq
	BTUInyHuLG0HRVBP4oHRgi0a6LjFxZW4A4QC0h6jWYQKQ+iUtYr/nlvUi6SvQu86qIhQSj32f6S
	Glfz8tuH0vGkunXXLCRp35oVM7g1gdi/NeilibcLNnOeEvonTDGk5BvJPWh28LsBqs7gPRn9nwy
	ftHJqsvRvPZXHTPUzUUQ2IYOWLaElAqYser3eVVZ9CUdmiqiqoVIkCMYTHlH5yqDYCN5D+mzZYi
	2hnOfTJse96mCAszGOShWQPU31Zh8sfEw9AXDBSfXdkZ2EfOtcCouqlK/oF/nx0RWDGbonKppbi
	VBdepjR2N1Ah5FA+nBA7VOib415PRyQJwjzwhwt+bCA79asK7PGAIXwREe3FaTvUn34nHggM8Nn
	QtmXLlYy4F399XL82S5oVdWsOmsgM0Y/Lh92eKoXlyV+kVkx2nPVM/dsXQgNrEF9j35JKjUXXpT
	hOTP4ma3OwbqtKt4sJoz52IXqf5BBmZklL/dX1XTpKw3pEN3aLudE+BURX/9c2NXYTl+huzDoYX
	Nlt1ZFqzoptNOm5axDkGVzbOINGveN/iIMMaJbJyFdta2cOS3bI6LKyF0is+8JcxuZuv9iggdqH
	3/llUHJzRAJw0FEu6LAltnjMLavrRuf0ge/U498M=
X-Received: by 2002:a05:622a:2507:b0:55d:535f:fb26 with SMTP id d75a77b69052e-55d76a2070fmr824067431cf.40.1796306604770;
        Thu, 03 Dec 2026 06:03:24 -0800 (PST)
Received: from localhost (pool-68-160-167-46.bstnma.fios.verizon.net. [68.160.167.46])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7882e2c6sm365503251cf.12.2026.12.03.06.03.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:03:24 -0800 (PST)
From: Mike Snitzer <snitzer@hammerspace.com>
X-Google-Original-From: Mike Snitzer <snitzer@kernel.org>
Date: Thu, 3 Dec 2026 09:03:23 -0500
To: Christoph Hellwig <hch@infradead.org>
Cc: Jan Kara <jack@suse.cz>, Matthew Wilcox <willy@infradead.org>,
	Christian Brauner <brauner@kernel.org>, linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org, Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org
Subject: Re: [PATCH v12 0/7] mm, iomap, NFSD: stop DONTCACHE writes reading
 back shared pages
Message-ID: <axF2q7AuLuSzQ75M@hammerspace.com>
References: <20261112190911.84702-1-snitzer@kernel.org>
 <iushs6l3mjqkq65srej4gevaf2oeazy5j5miaipy6yxscetzjd@d4ti4qgbhman>
 <avtr9YaUNyjGHk4h@kernel.org>
 <axCkYqYo0E4DzscV@hammerspace.com>
 <axE0vh_NJDG_pSM_@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axE0vh_NJDG_pSM_@infradead.org>
X-Stat-Signature: kqq6gmf964onemcsgbcmb658p34p16mz
X-Rspamd-Queue-Id: 0E11F40015
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796306605-313032
X-HE-Meta: U2FsdGVkX18+2Q09oRTjbb9adOJhaKv9rm7g+squZ1kI5N8txZgRDwrD/iA1WR1iqUwb894N8W+/0nRQ1DOL+8vZHTPSTb7DK8LbhxlwWqN94ixyfa2mTQtTC5uOteGFGgfxk7X8FaB/BTievavZCqEE2GtqQ0E//yD1Bm58f0u9yeiZNlLMIiF4oy4WFKF3j3/CJRjiAqKlLB4mXpWkuMO8YYuJBMOCWE3h82sfnvftFbu7mJRAdQq+1MFYou9K4hPSSHm+ehy2PTPZCTs+o8xg3N/oR9VwOj2jptKx+qXskKp2wkVV8/wDKnU7b2eyboStI7tBjtIDSpdMPxgmGZpiTWotq1gCaChBwosnrxRLDT/5HpujGAxYEN1xXPYpPXUnToB2z6F0PTFVaLcB7TJZLrzaGiJ2LgznepDa0h0fAEi932wcR/f4XyD1MMBK10uqM4KE5cCNVcQeJFjX7ir9jH6J264X2KRFIBB4IWqxmFox+rv3H2LC1+CvG+wrusszGUgmFL4i3Mbo7VoXsINyM3Z8bpBxajDg800JAqWfiZGFtkYon3X+vrolM3aEbUo+t+eFG8FzB/GKovbvrePKDwn/cTkcIbjBBkgF0c82XDyRg4MmaMgqXUSTDjaE66R7vrsaVXKmmSASS1+5ue2eRJs7eKVTgaXw7phAYy5JFbzmRHru8ydzvSM9kYvMkIEfNCJ/SJGKUa/7JGhp0lBbGmAKk8aASm/15aK/7MMlFBsKLajpSs20kB3fwa7QtxTqkd9VsjnCSpovDyytQ83pQINAUIBgsSdoU1ANLGJ2DMjUJ4/A0bT/lwhQoBQzSMf9Ht59OoapJ875Ind4UyrDfPF7ABTT5Kl+tvTCA7+8UAkmzPSmup7Q5fz37mOUKaY39gbuuVGo2dtF3SF9pIJ+yx5GocL345Kr0k1syF1lYdbLln7s4/KexhS2w/hdql4CHsbXyn89QMP5bCo
 QMce1NB5
 KuHZjUGUcuQ7e+5YT3m9t4ayteudwhJYBU7DE1epkS/kxex02LiQL4fqS2Hz5T/3G3RKJlhS50mCeLF3T6yf4TrTBqaI54sUhncsoLEudC8aF9lNHTU4EnJl3x6/WJVIw4EXGzrGngezGIwfT/ATOnNrWyh9lPuR/fGJQK7jzn1aTm+dFDVu93QNKa3AhCnio6oymz8QxBtu2blxqyoCIIli8TJXrxQvAUWE2ggcl+ra7bCOsnU0pKD03iytjV6rGu1gKI7iTB3UI4aqTQv/mb1tZAQh6Q4dr3m/XsxHK5J4rnE2/1DjqEEcAKo3MIiS4bbUzm9hEcpzERmmsg+h77SJyqx/t+lVJGBIRFjT1ZOvN0ZLfM22IpQ3kWFWP5CrH0HLT26d7Ho8lGaYZoEZzWKxJJGvbV8RrDNGfcpTHm2sJU5eVE1SpG1CiDemL5z7Z+CmT7NzPwLc442mmkeT2XIfnHjglWeJvqNuKbiUFRDueH/9pnlDURvyd0GW7B0YjbtBPbsdS6fWbUbCc6mVqtXF/GC62qNIRIfKDEOQK7MS+KNyNHNIUOuuxZ+ZuIuURdZCym6UjHMq3kKS3xuD5mSf1r0LEyT7c0/9VxAk3fAkJVrVAsxLklv0tsA+vyZ2QgN9tbT5h4oaDTPk88F7wpQBs6eK/qbDeX/s3egNlPk0aEucRdQEweW5qgvZZGrRGDN+Q/wUYiLIM2xWp1UQSIqPFiE3p1TG7DD2iBBHh82VvhTY1C+UvfpleoGTuJyzUGlinStf5xsbFKj2ubkKTBOkpGA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 01:22:06AM -0800, Christoph Hellwig wrote:
> Hi Mike,
> 
> even when you drop me from the recipients list,

Yet somehow you managed to slither out of the depths of your ego to
continue your simplistic effort to taint work that you didn't even
properly understand when you were given the respect and opportunity to
contribute in a meaningful way 11 revisions ago.

> all my points about forcing this benchmarketing code onto the kernel
> still stand.

Handling misaligned IO isn't some conspiracy. Please stop your bullshit.

Hopefully Jan, Matthew and/or Christian can see through you being your
worst and realize my changes to DONTCACHE aren't the big bad you'd like
them to think they are.

If not, fuck it.. I tried.  But do try to suck less Christoph.

