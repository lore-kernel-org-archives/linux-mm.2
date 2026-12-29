Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94759606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 18:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ggik0ztU
Received: by kanga.kvack.org (Postfix)
	id 2E02B6B05B7; Tue, 29 Dec 2026 13:09:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 270476B05B8; Tue, 29 Dec 2026 13:09:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0BCC16B05B9; Tue, 29 Dec 2026 13:09:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 909876B05B7
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 13:09:06 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 12C60A09EA
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:09:01 +0000 (UTC)
X-FDA: 85597806882.10.6BE1FDE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 4D0B280016
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:08:59 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ggik0ztU;
	spf=pass (imf02.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798567739;
	b=v6o/qeezjq4v4ShXmRORS+Zy1Yua1ZlMMIi2v99FhFnxb8/fo/rPIMrTjhHF0vLf+heICv
	X2VMoEAsKCKc/Y7edN6STVQrnqptvKFtOi9Ag4v5cGDerBgpn02FNGMlfH1MfChdEPLh0u
	GaQjZMQUQNTeYwSvx2VvCx1fWtbDVBw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798567739;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OLxHjnKeNmaISPotulw3djXgrl6B3aoN/XH/PyMTaAc=;
	b=EkCCZ+S0aGSWRoTubloBx+a+3/5tS+aRQtN+8+vVJQ2I/0MAD8ZBa/bwJKTxeHJOkb4RdP
	EOh00gULAFS1SINss0o62Cc2or7a/Y4v9MIVujQNjuNf4xmWa7xBWpOJddqfRUm0kuHUDd
	1vPr/G7/5WJNTLWuUzb8E8iywwj7//o=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ggik0ztU;
	spf=pass (imf02.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BB905401C9;
	Tue, 29 Dec 2026 18:08:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FE4C1F000D9;
	Tue, 29 Dec 2026 18:08:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567737;
	bh=OLxHjnKeNmaISPotulw3djXgrl6B3aoN/XH/PyMTaAc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Ggik0ztUr9/ehH0MbaNW1zh8rpL9MarUYrRsEFnbVO1rQ/iohWF4ipOtgEiEkpefZ
	 dLeGNgqu3/4UkW8Bk6LvqH9GbCof/MOOn3RBkQcstnfvnK8xOqRiGt3Vrmp49Whhqv
	 Sot27COe4Ce1/X2MAmHUuDc2HUnSz3eE5dktaq2H4Z4luE76ceRWRr5D6Pc4dT7gMr
	 Z0JEg4t1frf8a/gZVh8zb0iOnYs+LGdfsDXZMgXqRfPWMGPhsR66oakRhqWOwdFHPd
	 KFQfhGV/I8WDqfEyk88dOC7WR2RyE1UlntYhPs/HQl7+hno+Jc9mxmBMgTXIUHpmPz
	 XRB402CuS3SuA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 3/8] liveupdate: add sysfs counters for incoming
 sessions and files
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Rob Herring <robh@kernel.org>, 
 Saravana Kannan <saravanak@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 x86@kernel.org, liveupdate@lists.linux.dev, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>, 
 sashiko-bot@kernel.org
In-Reply-To: <e6eb27a522ac3f88be1fb7818be7051acd961cb8.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <e6eb27a522ac3f88be1fb7818be7051acd961cb8.1798561164.git.chris@chrisdown.name>
Date: Tue, 29 Dec 2026 13:08:49 -0500
Message-Id: <179856772923.942462.15350440502453134438.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=437; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=8VVqcMeDakRVmtJU2Y2zuyFRCM6l6l/64C10MySXeII=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrM/cz86pBQiJAHCoxwPhppW5AUD5ztD5Zv7x/G
 yDvO5ypYK2JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazP3MwAKCRC7dyhM23N6
 3lAqD/9mqyrJL92KKK2YIv/K4OIOrbbuVfQbkHWnkZLQ9rYS9R23EsW8gkWct0XSZDK6kDDGmQ2
 KxI688y1SkvyeY01zB8ROqbUkJDtQt3whoVummFXeikZsWz8LRZrvIzYabL4SuqxcujgIZZMCj9
 O6LRf+GX96cv4b7WwuXkAWoH4QW02vtGewWOGBE9cxzCByxTtsmPAM6qn1Z9lgRdXdG8O0V8esh
 RcBfjs2zO6V9YtkI05L58hVfZBUXXTodSeLP+c9ftuPXeQQENc3V2UGMcKPvUehdkN37cI8rpP/
 EBsFHf0hIVzx6Aw9Jq2GGiUpZ68uiSF3y8fcOCde8WkWwogg3QdInHcTNZXuJa8+AVu4+7hEQO0
 u8oHQOhvBJgq7SJRSmw9fjpycKMeDHtHOypgZAHkulOWzxEfJ9fmoqAEzKeg/Sqemf0mDe4lKqs
 PYbzQaN1V9vJhTwN1xLdYq3h//9XOX6JXKv7ldcuZ0UbAf4Quf1DrhZu4zp2QY+eRyZa2h+Rz1E
 79mtQm3lpb/+jYoTjGqtm1od/qd6LoWQG5Vrtlubdd0+JAIBHgwCQ3xATw8VVgcTFLIyKj/0a3V
 AAgoZLJ+r9RFaNbi8CLaEFklI26qHJbrTi0xQIISlt8gTFw7orHajtIrPJynCtjY876AcGoawXd
 iaMxz7JbzVReLTg==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4D0B280016
X-Rspam-User:
X-Stat-Signature: bt47xi3bmfd7fo64do3f7z4z5qfouw5n
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798567739-193967
X-HE-Meta: U2FsdGVkX181kXidBcDn6I2+FcZCkMDHFoft1txQjDPsRH9+N24ciz8vjl4+JHfn+XJa/sAa8DhHnRB781jl5/ox+uEKPbfbEFNUssHzVl/pZR3SyZLAGa44D142rF8PsLEctPM3H/Kxha+4fEteBAZ47cEUBcbMU+9wS2VRvgNYs21b3NXqldViYQ2iJESLiMmlRtGWnHWFyPiiSXg0bNYw/J/EBa4vufA/d63FpVfEIOkfZGpMJ0a6q6Z9ZY0ZGkK0sRnheZ5Nn/WBhTJJK6MgaEwDIYpelwr2AnOR6zIDn9urJCTzzx9SiJxwPVO75CcVZQa9hZtI+5mweTMdKL/1cn7BsdEYlCjXRq9WKgyo6xpTMNFp0bY5l3VFRD4biswwrlxR2yGwXOg3Q6aMxFw4N4si45ApdhiLDtMGEWZR0lpViiPwSXHnirZlexlmo8gDe834MHytSAM0kWUXTtv8ikVh/rUu96gcEOG+RV0pcZoiCgNq9mTkGkU7NoYLYF/tO5jHVGmQWTtzLxjHB/D7xH7mQYtuSIdQUtFCgWSY2g1sziIX8o5gzdqkpr164/m8QdKTmVVqg+SFXbL1cMQULyoY9Z15krGSk8EQtgTI6NAFmru52h+3Qt9hchd50zzGzXVGPwJ835HcB89d6KFcUMRXQnnAeBJy/tXdcgOkX3rkcUeCsFld+wUmvKHcsQ+FwL5A5UCWrjqV7cgn90MRa6QNJJany2O9JJHJZT2GcQJu5FoFUKJvbpOcskOoKasu//HWSiOjmLuvXZCOwRAVguGlEWdlu0sl1yCIDzFqYY5sFPOeslXi5kTsOu24w7CT0ffIyscae4QlUNsa2mdKdRut+ppkTLNglsFA00v1qMKiyVh1+qhjU5Mh4nL/b25agjwiH4zW5xJg4s35dE4rwVULCYsovOjdXIyWqorBXR17nfxgKj3o+Q5bTpTPy+utcWkRmbObrNd1ukC
 5xmSfQcE
 lU9vvTMesm3dQXipOgDWp23K+IOAPvfhizSTeoDRiv3WOEIV9vwYfdCgAbUMBgIDn8Ru2q5exHhhS0lhRjEfyBMFgZD5KQonCw66K6kOpXcCCmsATd4e6K3uArgavBIsKbtteOFsCnSy8m6zLKyz5Ufwv3SmEWSne1pfgDMOkHV25ULYeOA4othb7IatCMoojfyzlbnQ7Bt8K9b6ixcr/7OvOIsf45qvpJXqZ6Pd+ywBSGtxU+fwQKJVUfutOGsDNwrzbwVqGX4KM10ba6hl6Ix3hUJ2JYOBa/+bqg1ObwMI7swbJixj3EN4rN3TLFaMlIiH7MisVica909iuVOQw01D6diuesBe1qWCmFX2ke5arU98DThh/j4i2Ng/2X+K2tEY/iEcdjZpU/6aG0miYF3Pyy475aRewWuSimZuYCaRMnVMfDxSckBEyNSYh6X16/ngq7OcrKV3xu2a64ZBB2vo5rA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026 16:20:32 +0000, Chris Down <chris@chrisdown.name> wrote:
> Our rollout also needs to stop if a file can't be retrieved, and we want
> to track files that userspace never asks for.
> 
> Today the process that tries a retrieve sees its error, but a fleet
> collector can't see that error or tell whether a session went
> unclaimed.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


