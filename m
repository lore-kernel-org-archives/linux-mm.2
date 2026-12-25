Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0AE53606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 19:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WH5sYRs8
Received: by kanga.kvack.org (Postfix)
	id DEEBB6B00EF; Fri, 25 Dec 2026 14:03:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D9EC56B05B0; Fri, 25 Dec 2026 14:03:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C671E6B05B2; Fri, 25 Dec 2026 14:03:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A20536B00EF
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 14:03:27 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id EAECF801A1
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 19:03:26 +0000 (UTC)
X-FDA: 85583428812.30.02D1AD6
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	by imf20.hostedemail.com (Postfix) with ESMTP id E477B1C0004
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 19:03:24 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=WH5sYRs8;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf20.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.41 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798225405;
	b=b67+cRGOXF/kFRBavDOMRxplYdBueutfJksg0yIRf3hvXu/Yl4yPOLTq5slAGGfc+H0RgK
	+8UJWMoXHcV+aki6o7+UapQWBhH+7CdjQMjUuUEAehUGxnQ1t0gw+M9pwPhdBBjeSfk/04
	md8NlM9M7IY5Y7HuYsCroAn7G8HLEQQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798225405;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x+S+lqPx5JmTVoCNZZJR642fnpPUI/lAYsKFRZ+iLAA=;
	b=LYCYSmyokjvfJhHzsMg2mkFjs8rYGmS4wD1R0O6rGi0IZkoxBUoCHFAbEC9b59nZUWDXRp
	KMvrBgnEJub1XRnC+Qsis1iHL510CTolefF6gkXH0PCLoLnjuDsWrVu3Gvq0GtJLMMzHJV
	jGLxiXPCgKxpMT3dFFJ03MdBos0CXuo=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=WH5sYRs8;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf20.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.41 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso33770335e9.3
        for <linux-mm@kvack.org>; Fri, 25 Dec 2026 11:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798225403; x=1798830203; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=x+S+lqPx5JmTVoCNZZJR642fnpPUI/lAYsKFRZ+iLAA=;
        b=WH5sYRs8Zpxl1lhOEhfQgnXfQlyxY3lcmG5R/MWwhvkmImCMJPoG3egpFfHqxwTAFI
         Gf8E/l2dE9j9O7rdcS0VQveXxcYQKEw4jLJn1KR9rsp0OMOFDkPm4SfBbpI4CR3xUqTr
         0sK1iDMPtAUGO4jubjQ15kWnMKMrS2cv9w3Ak=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798225403; x=1798830203;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x+S+lqPx5JmTVoCNZZJR642fnpPUI/lAYsKFRZ+iLAA=;
        b=kXUtojAKKpM/vCaM9wfsWQHKo7fYRjjUh0Rs4VMagXT21dEO1U2Mv3oSXRh6K+ra7q
         Cns8SiwbsHP1ut3mK/PRtBMbQnJkmpM8sAKdJ9HiUK1v7rd66jDLL6mRSXgXSZrSSRuv
         JS+3kR5KJi9dBActhaG9sruywoaefSYY6iZobtEFdq0eF769d2klq0+xh6xB/9izUkVx
         qgbUF+eaEcBTPv3hroPF3ZNk8slwnwVIgK25QabA9zPeHjuPbTfKlDsxYFp0CMNbqkJD
         88exBwynGy8Ob4p4qRNbZRLEOEyq0ry6Zbt92mPZ7XmGwlu2W9wqfUVA62gc4wC0IZre
         /QCA==
X-Forwarded-Encrypted: i=1; AL+hErFOof2/AQVPUk4Ow7KE2b8yguHJV4At7sSZYVsRkiez9OOcPlFJHxk/O2PH+xza7gPmonQapYYyXA==@kvack.org
X-Gm-Message-State: AB4q+uFsX9KywurSCQBaO5x7HvTk4ilxRQjpHtc6saRrgCzCPHbtLyJN
	Sx7Ag5BOU8iGxiN5x+OewewQnlio81HgHlvEvKkJT4U5um4MW98Dg1lfJ5Wcky+BxU8=
X-Gm-Gg: AZFdTZceKmmx5eK4PbGrw2K2Y2GUYb0cwIwZJzHxahrEXqeOVjpdM8CDof+jxBWl2j4
	6VgXQC+8NnpzQsyDsPEZOGFE3BY2b1w1adgT2klqAV81McFbVE0U6WW/RBdUYk4EEwh5jHG52e7
	6Jv1yTLB79X4OcPDilffxRniKMh7qFtQunE1hS73N1sOlvWl4LuWebQ5RsoyPJ7QKxjlFbKQ3ZO
	c+FLw40gMh/EdoIO3O4I/YoKlHClk/Rjq39Z9W19JjGF66cHG/17LTaIMEDj0ZUyrFXQEagbUTe
	dOeQOUgwp7APSn4u5B4QJg6SgGlsorMjLNiJx3HSxApj+zwZm5mFYs4DogvJmKuNT0g7HGLG8Z6
	BlQtTszjkcdSv+7jyKVvuVjXEv19z3YD11yDsQNY4EwSKG+QSPp8Strz9K/PuurynqfTbU8dG4j
	jwTsM/v5YSwxTH9rgypr5WyQbniMr2BVp4xLTbbxTq8fYYC4ToLRSjMa8Qtu94OXW8KS/ap6lQW
	T/KCRUlNi0GUhTXvHPfpfOmXJszshDvooKv22pHQNktauIMAV4i1elCk+m7oSn3c2pmaCg4zRxe
	dIzF0s6PFaQV1TkmBOEjGy8lhv0kj/bLcKtOb2pRkOVT2Qg/5RKbX0f8HgdbNXakZV4zJAdWXnz
	N39tTgjSBjo2JMhgSJT+uwonRCCW8T27sEsqL4mIyx4TBwcS+goFtQWgJ2T9yHjW3JGa15jujlk
	p2r0itxDneJc4DATvhU6mxvMxiyj7RbaQniqCsEWroiFEUDzWoCsSkxzarB3qVszyuqkmQdnW/5
	59xjSwVdvIgkiRJowJ5lKnE/KDU4g==
X-Received: by 2002:a05:600c:4e41:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bdcf8d0910mr210514515e9.18.1798225403105;
        Fri, 25 Dec 2026 11:03:23 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm40610549f8f.58.2026.12.25.11.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:03:22 -0800 (PST)
Date: Fri, 25 Dec 2026 19:03:18 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org,
	robh@kernel.org, rppt@kernel.org, saravanak@kernel.org,
	devicetree@vger.kernel.org, graf@amazon.com,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, liveupdate@lists.linux.dev
Subject: Re: [PATCH v1 0/3] kho: fix FDT property access and stale handover
 data
Message-ID: <ay699qEcHm2aYxlm@chrisdown.name>
References: <20261224222938.811248-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224222938.811248-1-tatashin@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Stat-Signature: ozoy5hehk4iiet3ea6cd4jhww7cehfhd
X-Rspamd-Queue-Id: E477B1C0004
X-HE-Tag: 1798225404-850156
X-HE-Meta: U2FsdGVkX18ttVx3s71PIYokVOK1aSaqsbmk7fGMrKZSzhwdlvzCYD2xzw1zyHSTgFTz0DlvKhVOZHA6+01Q2k6WStBaFUDXexQLmC2qxpIATic/y1g+ZyZMxozdwd3MGCEbEBo6mQfZZ1nc4qQmQFNcAT74xgR6pu3hfjieSqI+kK8mB9mWDwFc350hx7yKQFxX39SDO0Et4vPDCd6aflTGu75fNTAVGbtDG1D+UouiSM9brxSoeLby5sO+q9OVLn2o2eeQMnB9OHxk6lubfdPbkIntOe99b0/nPTNBxi6DhGiyNKppFcvbR/FGRTcCVeeD0wUmQmabhQFdNIureN0Ur5DsFz/oOme/A8m36594oCiiO9XmAy7CrNOYcEKTe89n+CBFcpggoYoJ13gDiz7RPLCT0Z12SeVdiZh4C3xayMOd30cbTeCgPe1P4E2Nis5LFtvGJMWczAcZlT9StCYi9VPVuUKf4M9qXJZWcZAIz7pb6tseqcxE8qS1mdB7VQeVexotwHOLQcbc2vhJebFBBSAyfQyDyhj9gOli7LVS35klADd/t0EzxrtBJCMEtm64Xnwit3mXMo/Hd7SNp3iiNcn4G/OVurYWIKs4EaIqDllvYPSjbPv8XHwtxBuEMqcJtz0DpoCgym5OiON/QWAHxUyHY/pHKhtAxUgcM7aZsax+HdAndj69tm1Y0BhDSNXyX+zSaD6gxEW6VdRIJwkW+0r25ivHyPGZHa4qqRSCXUMtC783/qszLcjlmDHEZ8eHni44EH/J/bc4hiN6tq10+qHtpMdHp7CZ4taB56hJvPTItgyLL77MNYqvlGOFzkhqSpjuk7HapHjkyZOJk839jjhFZL620NznjueLhHS7hpv0/9fp1cxue/uWlniVmGWIbkQtRVO3ysZPGpt1ja/RYZVKOWfra/zNUwT7mUfBxLR910iYhuE4FXJxeRPCUEBrJQNZCB6H5RU+5CQ
 cVTRBhJM
 mgYykxDW5kt1ECf2ryhCBF/tIJR2vMMVCIxU/NeEQPBY7W59+eS0KnV/9SiNVf+tnWL3RubSvruQri6Hcs+btcxnQ3euQCoK2cSc3a4PzjAzjN6JrQaofGUOIScusY6RAA2uJqnCQUJrsGXRSmYPXCxMDtvw2ruG3lo85ezwpZ6+GePCbmgyGx8Ef5kVH8ubv8w9aSyjX5NZd3r/bDZ1I/xJw3//1K08JbDzy4fsW7aMUbwBaKPITJp9Uejx2D63Y80a4Xh0CIDaxjcl0LcwTBVv2hLUw0mAqaPuhaeKlNocxei+mYOK1NWV7GpGZ2S/cMoZB+3ZfCwe4KSk1ut7oPK9eRi2RmwLAkytnw1o5zSxpMTEOrU7C0jkReDxNsMHYOgPO+7iFn7wgsPtLZYbUnOeW4W6hNkpv1IC9ravVKtmIDwDghQxM33jpyhZRW+DTlCQHvsut8fF8Ugk2dTTZGd/O12OhTUIw2HnC6+f/r+0lPKiAw9jW+mIpFlgGzZF6fh/yecYb0hSogddrsVVYRuNw8dI/10plH6N5svUgKsFVu1jq6nh1sXJsCHdXXSp+ig5eK6kzOgfttWJUSNME2E/JhXUbcFRTuEO2TgsgePiXQxVTVnN4qK65AJ5v83Bm+OhZ/lqTx8iWHanju5tn9zWAlnmg5mjo/NwnEdu2t9AIoHGkgiHj/veYj8jICPub/BU4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

Thanks, these look good. I reproduced each of these and have verified that
this series fixes them.

As an aside, this isn't necessarily something for this series to fix, but
stale properties can also get in through kexec_load() as far as I can tell
since userspace supplies the device tree there.

On arm after kexec -s in my tests doing kexec -c from the second kernel
ends up passing both properties on, and the third kernel then oopses in
__kho_radix_walk_tree() during early boot.

By comparison it booted fine when I removed the two properties from the DTB
first, so maybe that's something to think about as a followup.

For the series:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris

