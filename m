Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95A66606A329
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 10:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dORRYz6d
Received: by kanga.kvack.org (Postfix)
	id B86F76B05B2; Tue,  1 Dec 2026 05:38:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B11A86B05B7; Tue,  1 Dec 2026 05:38:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D8AB6B05B8; Tue,  1 Dec 2026 05:38:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 28BB96B05B2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:38:52 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E4A89A0D82
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:38:50 +0000 (UTC)
X-FDA: 85495066020.19.7E68AD8
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	by imf11.hostedemail.com (Postfix) with ESMTP id D1ABA40007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:38:48 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=dORRYz6d;
	spf=pass (imf11.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796121529;
	b=kFs7dzPWSBVJXZkLKqVcIu084sVCKyq5eKVLP0sG0MO5jxaFvaxq2rRtBfpSF1+K80rBZ7
	wXcAElAxdjU9LB8CAzcT1D/MFPbyL/WV/1f87b+GUdBDpR3KWq3djp/jO9AP4MlHZsSOF9
	ehPs0o5/fb5+DSlKsutuIw6L3YCY5qg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796121529;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5E9yACFQVN2ttGakmThqBEqwTi30xpuc9ejMUAYEoJk=;
	b=yIchKxMEfTX32ruP3858+h5gbPn7z4yU+cGolX507Ia3SSzxm46dWwf+gBivSdVHvXnWb5
	hvweJeFlnqY3DeDlFcKdkOjpp45x8dM5PihZwsl/Y8CVghngudSBJx8wHHcJLqVUCMNxGi
	Cdho7B2ZF6wGfYGVgLr2jgpdoQXW2y0=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=dORRYz6d;
	spf=pass (imf11.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so147634135e9.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 02:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796121527; x=1796726327; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5E9yACFQVN2ttGakmThqBEqwTi30xpuc9ejMUAYEoJk=;
        b=dORRYz6d0Y1SQXRz/GeI30Et9lkWmpaV5Ts6pdW4DOArWuDWRNo/GtnpW1okPMwoRp
         BFtrAvf1zQatnVor0qWjH8uuVObbeu4B1cyfmmxEpwHJmNc2tsnjfQ3mpUF6QW0d9IF+
         j6/OuaB0TfQv8wMbQ5cpkJCr+HI6j34UiSr66eEq38LdMgWpCIVoX8+yFyvmM+plIfY/
         FthHZlmU417z02YY2r2s47HiqvSjKF0JNiLBpsyWS3aKPgoU3fIIwicdTsl5wlficwnw
         XkCqWZpzdukvsyb8NbaU2xqlapkTJTVg3rV6bRo+Fnaej7wAq9uniWNUrQrA4tHaqU56
         ByMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121527; x=1796726327;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5E9yACFQVN2ttGakmThqBEqwTi30xpuc9ejMUAYEoJk=;
        b=ZEzKVtc+znFm+XK2RddkdOQcxo7x7ueiirhluAReQIgQuasgXtqqZGv9VLEP6+5HVW
         Kkzgzd7o551OqKipEEUvhDOj8/ZdD9hwOnPoYMAdrYwTiLQUps8/ebP620CPJvSpznXd
         IMz888HZpN7igLmcHOdghX4XeFWnaRS6916o/lrn8tMBP5zCFrxq5+E4AGTM6jWcg87W
         +jfPRS9Z5V/uGxO55os3PC3JHCcHBPxaAP3M99xIFNetuvrfLIYq176ahC//TdcUCg7+
         VQ4vVuHrFa52jSfxN0PiHvNCUQ3M86+tYzgrJ1RxTvW4/Y80uzmhamMfmi5mmiMbXf+t
         88+Q==
X-Forwarded-Encrypted: i=1; AL+hErHDrzGHRBhG6f5Prv8wtHqG63Tw0tJRd618MYI3wBKfHpeTKTcK4sxyK86Ei+h443UOQDOZZZYvLg==@kvack.org
X-Gm-Message-State: APuU4Z/zGC1u8heBYUpSSS+WY/H9RpsTdy23ble81j6EgSm0Zj/nRB21
	gDRQyADEx9wcg91WZP5QClWMZm+2BiL2ka6Huy/cWFe3dICP1gvPJw0yWuIEa8ktPlk=
X-Gm-Gg: AZFdTZfwaIO6eyZEDTTiVsjeTNwaxUQuXtQy9ZqzDWo/EqUm2fQe53fdxijIQJfLbLw
	SUSK5lMRWDIw3SNw0NegszpnwF5oZ/Rfh1RYUHZC2IAYzgDrKBvyZJUyAvRz2F2Qcr4Zxeow8O1
	vBJS68LLFtmsNb34ua8C567zTbktpBMnwn7rFPzN8boMAgn5ci2uRtakIVVjnJUn4BohpMdIJsb
	t6tFwQspwPrDuNbEhuIaO90FQiDh5N2StGLag4JYU8MTiQRFG9nYuNJE6Y6jaJxGxZxkITElc4N
	z1i1H8gInuF7lGRmqIPIW+w7cXMRtsdDq8ATEX6Yf/VdUxkiqkYfL2l84V6Vd7wvpyVoqwIKj3S
	u8ItzjpEJAO0BUxAi21BKPaI6sWPeEIVCBHJDjIVFF/q9Wi1p+3Mg2st6h6ixB2goUtEsY+LQEA
	5460lVB0OnvE6chFxOgGMe8LvInGinmxGsNIzanwywBLVEj1Vp6RWRxr4zl1v5g5koBBUSQitSc
	jEE+dI7ky8rWFiKnL0enaySi7l5XMr5nF4TRw7qan7rV4ARqtgeNIECP1SaCQABrbtfcfz0i4t3
	o86zQQ2h06FcPnoZrn3CsOV2XNNXfJOHwsp/bn8=
X-Received: by 2002:a05:600c:154c:b0:4bb:6a78:7c42 with SMTP id 5b1f17b1804b1-4bb887c3428mr727320425e9.1.1796121527363;
        Tue, 01 Dec 2026 02:38:47 -0800 (PST)
Received: from localhost (109-81-21-11.rct.o2.cz. [109.81.21.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a1e8bsm817193485e9.9.2026.12.01.02.38.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:38:47 -0800 (PST)
Date: Tue, 1 Dec 2026 11:38:46 +0100
From: Michal Hocko <mhocko@suse.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>, muchun.song@linux.dev, osalvador@suse.de,
	akpm@linux-foundation.org, azpijr@gmail.com, lance.yang@linux.dev,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	Qi Zheng <zhengqi.arch@bytedance.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/4] mm: gup: allow long-term pins of CMA-allocated
 HugeTLB folios
Message-ID: <aw6jtnFk2fZi99-H@tiehlicka>
References: <cover.1793850539.git.zhengqi.arch@bytedance.com>
 <818fb0b4bbb234e4a2bd0552d61634f1a8431616.1793850539.git.zhengqi.arch@bytedance.com>
 <aw6PjVj1Z78xpqnF@tiehlicka>
 <a62c7f39-3638-4e2f-90ae-a8907c7938ea@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a62c7f39-3638-4e2f-90ae-a8907c7938ea@kernel.org>
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: D1ABA40007
X-Rspam-User:
X-Stat-Signature: tuty99huiqt34zzqph76otwjph9wt8yf
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796121528-306078
X-HE-Meta: U2FsdGVkX1+AtjwH9sILJ7HhubHk3teqBz39DM2EFDoeI+FYWW13nvZ54syvmLbYt8JIHiMa+89YQJ/VnP321q3dBlPcc0izy6diRkcW0NQrltd3t6dA32xPWWUcyDzpPcVyIdCmNnIM/d2jARmLew7o9jYUCVPZE2wm8jdbBQzwZznqqkIzQFNIbtxT3OQDI+OruFTNzC8eCFknwEnyn2KRpi93u5u0BrsjgeUJzyYu4OvuQsi7NGrxZaI0rmz49H7O5KzUfvOe/fPeDbwC94qrMqH4LW1nzHyY4vaNBvK2uD9jc7XINdBbkR9K6zVNF5Lsvu4UF1T6o582gicATZumCsw/jdCdIgjv4IqIrPsCksduV9sszLut4IzftKvYMHwEgL593UIF6/bHy5cNhVTVY6+CNwjYwEkS4sbtaCFcD+Onj4rtj79uAKAi+NzxT5IHfO3YkXErfnhlelxpp9B3Tb0p7qWorOybk1QCYdcZcsD+NN+TX6vZOtLjfAcA0cfnBcVUdfeSPM/Vsga1+75Kzq2kvHFVgRARMJoH7dH7w/BNgzHRnUa2CuhLcdeLAa4sYYu5rEQBHLYyHar8OS7VwHlpEMNtCGo9FgLM0OjSaIQHoI4KssvFDLa6Z0PqchmOU2PQYYew4Tnj6X1Hqa8h6BU1KJvM6y5JYK0VR6DGVpLzCnERKvW3su68LpimvzsHs525de+gKtkO4hXJaOWkYO4dycU1vFMRPh0W1PWzWijVts622TGpVyzOzSEG8iq1wgRDT1EXCYzLYgS9nxTKVuR2xjk446QkyO4JH2A3a6+ClbIqNAvRyQE4DoZ+4XAblVxxX1p0zqpQuGpWYsh7zuAf3mbeyUsGnbEHU1I2MncMyjpXcwnPpotjhztFUViG60fAo/B27xAvUrMu9da+x3FnDSt3dQ6WuXlSwo750N3p5pgDYqkf/l7JlZR3dLPsVxxN5HD/Zrz1Pk+
 o8BohEg+
 lT1i3+4WASCNoglcbTOsmOXhLa/xNAdZeQE+5Y1oOFUGX8EJgXr3JdLfOeYj0Zrbg8Xl4O9/Qg0IzMCD855kRuF6XAquCKyjTu6rJkOeJRZUDJXkVNSOjGFfl3JQmjdFfQOSD6tk8VC0rlF7Qq13vRVf2D8mTlXCa3rQtEfN4xCcCh+Aw10zE0WqSjW6dTp8fJFIoOOpdquRSSpom+HEq3M5Q3mXGlEwMdVfUULmy14dI0MUzb8fb7t0GK5osfk6DWLSiqPLMtE0LeuTpQex4wvCAC5HclG3bPFNmJKF/MNl+qxtbrM1XGU849ydTZmDIgN5KXljHmpI1SpemQymgRIhYUP6Cqf1F1vPs9rBBtVEAFYYnDnsaIYfm2cw9cOGUH4U9ZZDYyOJFBZEs8pSQYgoIYxJaiVcpfM84y+hLLo+n//TSgofWeDzw704SD+UsPQhhcgIJ9paSD1hySUViL5LGQ8daXsIk52F6gG+aNDfS1ACLqaZXnm7nlBWDN08m4/PwlBYWrJGGSrfz/KAuGYmQS8R/a+sp4QPV66hypMsoj9fKQkZyBWIBUkMW9ngsEH2pip1l7iIShAWELg4yFYi4e4De0faNkAr4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue 01-12-26 10:26:03, David Hildenbrand wrote:
> On 12/1/26 10:12, Michal Hocko wrote:
> > On Thu 05-11-26 12:07:44, Qi Zheng wrote:
> >> From: Qi Zheng <zhengqi.arch@bytedance.com>
> >>
> >> Long-term pinning treats explicitly CMA-allocated HugeTLB folios as
> >> unpinnable, causing unnecessary migration or pinning failures.
> >>
> >> These folios already own their CMA bitmap ranges, and memory blocks
> >> overlapping CMA areas cannot be offlined. Allow HugeTLB folios with
> >> HPG_cma to be pinned directly, including in ZONE_MOVABLE.
> > 
> > Sorry to chime in this late but I just learned about this change
> > recently. I have to say I am quite surprised that long term pins
> > failed on their own cmas. Is there any actual usecase to require those
> > to work out there?
> > 
> > I have no objections to the patch but I want to learn about why nobody
> > cared until just now.
> 
> I previously had reports from people using hugetlb_cma for backing VMs and just
> wanting to use vfio for device-passthrough.

OK, so there is an explicit request behind that. So probably good to
have that mentioned in the changelog so that we have that for future
reference.

Thanks!
-- 
Michal Hocko
SUSE Labs

