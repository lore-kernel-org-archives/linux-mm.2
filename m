Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1AD2F606A683
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 12:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMmgvpY8
Received: by kanga.kvack.org (Postfix)
	id F32996B05B0; Thu, 31 Dec 2026 07:15:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE3566B05B1; Thu, 31 Dec 2026 07:15:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD27A6B05B2; Thu, 31 Dec 2026 07:15:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C0EFC6B05B0
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 07:15:55 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2E7FF160275
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 12:15:55 +0000 (UTC)
X-FDA: 85604174670.01.854E23A
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	by imf24.hostedemail.com (Postfix) with ESMTP id 4991518000A
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 12:15:53 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XMmgvpY8;
	spf=pass (imf24.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798719353;
	b=VZ28Mkozl2t+EjcynLSOu5AyMQPE9OcA2ihZsZrJolZNzbfE9+/sDYdChwaAU/Nf2hNIG8
	i2Gk2937vxYjxjMMtZLBsVXEmpsrK2PeFVHhFb4EeTFN315jUWVGlysdsBJC5JouE0Mz8b
	SSUVZg+6wRSdfdFM7FRzhNf5wf4sins=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798719353;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F7NRvI+wzosopmiZTxYRt/4ps3NX9vRzRTjaBOWQ+ag=;
	b=O8Rl7jvdyFQkElb3+E3Drq4U0Ls64pD7/m66ySG3cbG5PNL7i1QsNA6YIy+/jW+GGkUWmy
	7tdyPLoRehfjeb6hSXcXFsX9a3CnFPDpmPnUCK2IOyKIY7/EiKlBjFH5c7OLBwfzar5vEH
	qNZ8DSdgGxZMwOW/PXstZy6SZYvVyPI=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XMmgvpY8;
	spf=pass (imf24.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so2340357f8f.3
        for <linux-mm@kvack.org>; Thu, 31 Dec 2026 04:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798719352; x=1799324152; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F7NRvI+wzosopmiZTxYRt/4ps3NX9vRzRTjaBOWQ+ag=;
        b=XMmgvpY817pr9Sljlr1G3wkK+ezk5cYC4SBw+DX/OmQytXhzSuFHEBAUTCjRO9KiIC
         +8gAUBsFv2wd58UTj8EYlozddsLA7pB92giVYGFuFot0VIPneWaQETZ9zob9PpoACTfU
         0zSJwxgDot8yYmCfB7lqSNiiBiiLCImZgS23U4ej/oajegECie1JesJHMSH4Wc+uedc4
         3wuDtyY6nKyccYTlSp/geDDhyEYH3AhQ1bcrs3UAzmh1RVXIJKKu8nG7yrKp2Zo14ACu
         NZXpM3yvuFM2vW9q4uARkjH+P1+CYfQ7UrlKJBZPmt5izrQB51BKlqyIqzbgvrXZrMZW
         zecw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798719352; x=1799324152;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F7NRvI+wzosopmiZTxYRt/4ps3NX9vRzRTjaBOWQ+ag=;
        b=oeleacT++gVkZy+Xy30OLxmy0TIM/ZTWbfKMQMPuy0z9NUbjmRsT8reypkVhuZmTsg
         nWn2tqNpr/Lln4WGatdZYS8O2cMJmBF57G+K8tttJD+hIgvq9w7OThUk51ZYB2JlomC5
         IC/svuVKi2Brot+6raFMA/kLf8xoqzqIdMf0/d6OEIcvebrYsZSW/fEqoJmvw1830u4J
         r8luRbt4nWNrVCQ8UEOkUR0yGqKd7RMeCt7Sebot1aR4koUMDjsWIdUAkddHaWw5a8FY
         4WkM2v6wNo+6Jv4Ckp7CPaIWhd91a2Ye69724jT7AzcLSyEW5KxRFbIwrGW3xqOG6EIk
         UHbw==
X-Forwarded-Encrypted: i=1; AL+hErHxURlRQ+Q7V3kGgfb/LtDNZdyrRyinucCvegQA/ic/Z0ij+JuD8V3GBaZeiVKS9VmPtVcliDDUHg==@kvack.org
X-Gm-Message-State: AB4q+uG6xi0yRnEtSV3LPoZuJAmAhY3BbXAxHFkGqAb7lTE1nQxHPXG7
	YtSHCmH1W7SvM8dwRGR+TSTW5kWHROf8MhmV1OXy+6fI+mBBZKIY9bci
X-Gm-Gg: AZFdTZeB2XmHX1ytctjEcE7KyGONuvjPCUKHRIwhZVLaUSfNP3R8yURSne2GtKa5nXX
	0XkwQTY7Hi9SiuafBPWX4QhUyo5zviVGRJktmzCcErCn5JNdFiAgAnP+AKhpVyJmmo1K0rNT86j
	q6EXa55iP+HUHmG0eguHGV6NzLpaeCk/qK2xJJGMgm8kM1353KhxBsgxJITupZNd4+Szw9EoUJ6
	FgoOUAPCpPGYxlmExg/9oM/UU82iDIX4ZhD4cecBQfy1DsYevEJp/lMVtcHuOHgMpmx4x1C3vvv
	0zzvwaxuMk9G2ASGdHsvLUrjJo4JidGNDgbP8dsxDE/8kgeA/3B7vL5WXpD7/fRmaYZvD32zq20
	ZkHE0AWW1/HDHyB59MVQSSNjqszteemghfFKTr6WScnz8vjiXeY4pd4/lSM6O02L7MuoPHjC00M
	x3Zyj1bzZjrv+j3k6xTImiglliomxjAvtmXURiDcmH2+fttK8p5VDK7Pz+mnQzF64/ZpnWVBrzO
	wvr8SxFgTYomm85IWQM/uoczW2g5TiuyeYnytHMCnHAZEwmiXkvL+VW41qpJk7UjbkkOf5h8eiF
	Q1IV4aNjGZ23/AKr2PRdzSApNkixuwimxp1gv11Nxd6gG9gKRnK+c01rqB6toq4K3+RjN6J7z/m
	F2GXihtN4+X0=
X-Received: by 2002:a5d:588d:0:b0:4ee:1de7:eb66 with SMTP id ffacd0b85a97d-4f1729534edmr12782841f8f.27.1798719351719;
        Thu, 31 Dec 2026 04:15:51 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm56857192f8f.10.2026.12.31.04.15.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:15:51 -0800 (PST)
Date: Thu, 31 Dec 2026 12:15:50 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org,
 robh@kernel.org, rppt@kernel.org, saravanak@kernel.org,
 devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 liveupdate@lists.linux.dev
Subject: Re: [PATCH v2 0/3] kho: fix FDT property access and stale handover
 data
Message-ID: <20261231121550.357f8641@pumpkin>
In-Reply-To: <20261230185325.3308678-1-tatashin@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: stpkzmqrgxi7w7ymcuxzugbon56n116k
X-Rspam-User:
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4991518000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1798719353-790425
X-HE-Meta: U2FsdGVkX18vAupPCxRFG3FZyHWmyHfAPeA3afJBSJl5GzfC1d55gtxYEWkYRu9v5gDEqdTuS6t8opTWG6luCZaEG1pgWqenALlQKwwhner4zrbIULXNrii4Uf0CD/hWPRWZOKXEhG0Gg+FKcDcePuMWqK5+m/NFGP2ZIK7BMeB9EDULc7aojRAPcT1I27ph+eqhfqOSnAqCdiu3+cHEsD/klqSXT2zJ38A/m2zY3oD5PVJ64UIDqwmom1nvH3jGcGlU2BHiZ0jBdZQgAm83iRmUyYrh3IAgzJB+CA86fjPUffp7K66u27xTgdt/S6P4ePGUyU+EV1xoIqJ7nQkOWfdZ3U95ZvyXorJLk5PeDH7STdbx1Ft2fl6RqU7OE1a5KmEkaixgLodS3+bLv4Cpoz5s1XkbiKF+6LZISIwyIn6swpIDeXFSOSkIlN10yE8wLoKUehSOFTYQKdm+6qVdHGmfhNs9E3Aq9LgTPbC0kfjAmC3ArYAIsOXNtzYJ5HtaPM6VfX/XHn3nFonJ4K1k6YvTghamc75NADeQZDea31kG14mnvyRjBB2PnQz1TXH751dJegtEbZ5aKj7DgA9RuqGL78b3Ek2kHIOyAt8OtUPm9Aetd0akJC7YABpA7B7iSVbxfWx9gNdR+rYx4zWvHonBDLJtG6iGVRcTk5rBYs+SDr5MFcPi41sU9O8seBfwG90fLxMLZ52jTSwFy07VdpHAA4RtDsPUaTU/WSrV8Q5LSHtvPEqwjXD+y2u2vtNnGUW2+EOpsVMnGVhdKz8tUG1NDjURmCQv0JF4XKuLkqwdly1McL+2q1U8dVeEu7cC3SONIci6tIRazBl6FSK4DGkfxE0s03/DDe6RI0AfAz0f/V+zayqkXu/YdHQDmBrQQUe+RrIk46UalpnLmpLYSwkQYa6c3+43nJDJkX8V9UurCoWVRNLDcboLJ1JJzo7RZGKfcd/RTUKyDPUQk2K
 1HVzAOTJ
 KqRq+kmW8vcYdWzBHFWpmovtii4ZBqb6xBrtxPCBHr9+Y1Y0Vfk2LHvpyth48CXlNXBmtsrymibUUm6oOy3Lc2aQ7m6mXmigXMK8CtQzKVGYku/mayjScbirxStEes3JlWZ134+soT0UjMVOIX2AWO5Sb53xNMSn4e0N/+1MPbuWDUw1ALTZa+aO8LFEUwt7CPsxiveBbuQmAD8bUdk9IsZ2HjwPskQgDy0ot0FI3ynulXvPLJtmyh5GfYetpLKOOhxqqUFlXllSWhWdtnn0+NKB5mljONxbHcfdFoe8t/uZi37EWtQjrXJm5CMiqAlASoi77qebcUPlKsnsGeyBzmbJ16Fou53jREeHrRPKzXvfYzuZEDD3Fdz8DIIwnTMKGl3UY7Pj6hVy2IkMLDVI69I4ch+qwkdKNqXRaRyEuA69O4cE+wEjNycVBALD3e/SxDqKusr4ep4rtKXtjWTlTX+elY0ZCPcWpTmx8aKGuzYoPZ5Es2oLQGqcPoy2cxMFv/GC3YnojBA2SV3ZhuOADR46bxujFyizyeYod2Gm+6XbKgKJguDvbZ+PIAr3wa8HspIx7AF/brBuQ+6WKz/SPdjuOAyY3mglfkuT6cG19l7ZYhUzFQRyQBRLkt65UG/Rqb239mJwutODKbBLopoO9Z8b6e5u/wJCGnlQ2sxeo9EUxtEA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 13:53:22 -0500
Pasha Tatashin <tatashin@kernel.org> wrote:

> A couple more fixes from working on kho-ro series...
> 
> FDT properties need only be four-byte aligned. With
> CONFIG_UBSAN_ALIGNMENT=y, a regular kexec exposed misaligned 64-bit
> loads in kho_retrieve_subtree(). With reserve_mem=, the same problem
> showed up in memblock. The first two patches use get_unaligned() for
> these reads.

Can you use a type that has 4-byte alignment for the relevant pointers?

This generates two 32bit loads on sparc64.

typedef long l4 __attribute__((aligned(4)));
long a(void *p)
{
    l4 *lp = p;
    return *lp;
}

David

