Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1BDD8606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 06:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RSdcTQFz
Received: by kanga.kvack.org (Postfix)
	id 7CC416B05D6; Fri, 18 Dec 2026 01:41:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7A30D6B05D8; Fri, 18 Dec 2026 01:41:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 691596B05DA; Fri, 18 Dec 2026 01:41:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 445776B05D6
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 01:41:47 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B566A80631
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:41:46 +0000 (UTC)
X-FDA: 85556158212.28.CD6CB80
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	by imf29.hostedemail.com (Postfix) with ESMTP id E271B120005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:41:44 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RSdcTQFz;
	spf=pass (imf29.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797576105;
	b=aiHzsNhzkackkB1JBAGZlpBi5pXPCASOCiHlZJA9LIWzTyYzpv/MiBl11buvZR31BipxqZ
	uLdAGDN1A0zOTpkDjkgEGKzyEiN7ZJ0Xgc+LSKTMWVQoT2+Lf9Y0w2P+rK55PH+zwhMJ0t
	O7EOMFm879k1Ma4pE3/6nscSXdJZZtk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797576105;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g+7wIDDI49tA0zPlh0wCYFeqjkblOmTkmPqGajKibcs=;
	b=da5xcGdaPKCwu93fD3GJvhgEx2pSdY5QZ/sozfATPyHjeIA8v/z9HvNfHIW4U3LqW9g4gb
	5crc0rVi1srlr3TQ8G9ptaTW+6UeUYymnIzbGXtgLYrpmEXLijx+Tvd9/hqLrrRr5PFU9+
	HeelmI00lNZeliy+2gA0S/KAs9E1mVY=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RSdcTQFz;
	spf=pass (imf29.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-67dc3b0f2cdso170024d50.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:41:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576104; x=1798180904; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g+7wIDDI49tA0zPlh0wCYFeqjkblOmTkmPqGajKibcs=;
        b=RSdcTQFzPhOoyuH9bmbApQJoB+8bU8M1n59+hwG9XFnFSieCbDpxw+Q/qglNEF/G63
         47Ul7ZHAxTAAdPnZslxp1m/Rz6desdlG8YknfQc6UKkIeDswrmIFQ3dd67Smc90qVmfL
         SO2SZnkQ9D2aMRM3rj9ZyCA8jZaGFLge9qtwUI+0Iih80F7STSeFFDtXWmiRjTmNsujV
         3BI415R/qkvCeI+oIxyykt7WJ0vLlrlKF0YQNvS2s4NyRIVHfo123M4uWF2aNGP9e6eb
         KABSkWqPOiMh/Nbpj9pj+r51T5TfBgeGFwjshbPASE0g7Rmq+UvEGxmK1Q3cmUMDuoSd
         2eoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576104; x=1798180904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g+7wIDDI49tA0zPlh0wCYFeqjkblOmTkmPqGajKibcs=;
        b=ESe8fq6ZOrUFv0Jng9rcHizRRysaaG8H8UU0sKgp4nLoTayFnKyPXaDzmjcsbngisi
         q4uAWSHJ3sMeKB4A+F9duOb4YyxxIdmCCnHhC1c90mS8gDsxV5UkXNv/yvm77y9agRGP
         p7uVfQxMcEcHtY7gKvuy138gWWLkkrG/cwYk2rHdDW0H/r0zLZ8ntiLDmKOoUNVvN+P5
         7dRtLjGM653+wrzv/kZTlSbiqnFhv0wwfIvZSs0IpssujbODEH6i6QiZ8F+YT41cNeif
         8t4HXJvTudqTt4uAAY5qzNY0LAivrxQgYVrSvqWrcHkteVKe2TLKJdVzFlOPE1140Gux
         Kj6A==
X-Forwarded-Encrypted: i=1; AL+hErFcm9MeKOXL3EPKSqDcKNP7e8rmVP5bk/x6Z03PZdoqx3htdqfdqA2evoiqyQ6/yAOcD8hfrcn3oQ==@kvack.org
X-Gm-Message-State: AB4q+uGiZynyo67nWIlvkzsiaX8KY0ACXl21c/Kam05H2VZVrKPyfBAO
	zFX5IaqyZWG5z3Afy1LGUJ8Qna05ma6x4bwSmTZr3ZhBZyE7aCT/EAQGz+WDyAqEeQ==
X-Gm-Gg: AZFdTZceMIZHYWEoStouzoJKnTtMbCIXAHrP0w4Ix4qzKbXJq33A0lg/OuirpMFtGOV
	HAvtQaq29tUN6ClUwscb9MMhoz4ljpYCvo6Q1gc8g+LKZmCy9v02oVA8hnko+ToSuCR39zUXLPD
	mymedmSDAXl8vFZp5jcp6+PaRV9ztPJQqxsAHqr+oz94FAT8+KGmC/jZ42IB8OsAZzMImrhVV1J
	HWbqOpEkVdNktAdgjRKdFW/gX/Qwo0iHyfVNw3QkzXRqRcc2/hQ3P2wrgPxqfW0AMfh1v6cHDa6
	tdno6S/xHi3ivi/Y87KTLeNHSenRBD4xTJTJHlfOgbWGxA7s5xjYbbV43/eGu8gTgdqerCUcsH4
	jdhpj6s4jUc6/TeuuK7kqD3IiBrgIRI0wBYM/Eh2otDMRkPivyql0yK8S/SV916ru0R+Zwa3G2h
	BxXXKiasym0VVdo0IR58sJKcHkdO1VLVa7212D2v4ScXcTpKUDlaWWbsVPZe3bt4OMd527W5qjO
	Yz/ge58SFcO096h0Gg5nxmHU9op8J0aTzcMzsdXxXP0ZU/inal42mrHyHIj2a0yYs5SyE9jp264
	cPxjaUevANYfypYbnmbPP/1KajLyi0gpY6ZOy01Ync46MDfSg7Ra5Nc6XMeMyu/vdGgogbMEjJh
	AyhpUDOaYTiu3nVXuIQ==
X-Received: by 2002:a05:690e:168f:b0:67d:eb6d:746c with SMTP id 956f58d0204a3-680bd5d530cmr1593704d50.72.1797576104014;
        Thu, 17 Dec 2026 22:41:44 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:3035:1ebf:d76a:711f])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680b1797818sm2463492d50.21.2026.12.17.22.41.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:41:43 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 3/4] mm/damon: factor report queue helpers behind an explicit queue argument
Date: Thu, 17 Dec 2026 22:41:41 -0800
Message-ID: <20261218064141.52681-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218022213.182914-1-sj@kernel.org>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com> <20261217205845.42772-4-ravis.opensrc@gmail.com> <20261218022213.182914-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E271B120005
X-Rspam-User:
X-Stat-Signature: jtptz3odugd7kmmojc7mnz8dopg58cib
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797576104-242714
X-HE-Meta: U2FsdGVkX19Jp5FhZlgky+mhLD+iTI4aRs6NBgEpJs6asSAa00lXjChpf1/ODQJDUDDLiY5OmvRxi84Ejfm4E/10r+TIlvLmMicf0LZB//jlf6MBMCpjzBAqvqtgEwgFO5qObjIeooPuNH+xD8aQSS5WAMKXR/zDgx3B7UHzG5xnWDcuWjPEcxBIvDf/nV2Km4ln2DIasmzIqy4jlywzIjbbogymG5uuqRfuQJiIIy+8SIvwTu7oGd08e+YiVkTJczeNcpI8PxEJUjvZKMI8oOq/oJ0xEqtchg0XnN/nRkJsO8UrD3SCOtjrfsNW+33khtqIlcNAbztzHC0W7J+uTd72mT/yADRlLC2iFMb3b6lP6IEuJa4sHfh9McD0qTjbadYOAxE7vH5ftD/U3PvidjfVNJYx9QmNYuQZOyi18qU2tDYOCrDPtxsR4e6Ueei942K4/HLgJ9d0zaRDrH67LbYnCUTJEkHSvypRSFwPmRf2zVmXCRbZKgvoyoGoKNd4Hu8o+YXVZTVuBhQ6FiPb7MEBsTpi44+tvRFry2WtYHeG0WpjQ/9i/VYhWL2JeRdnYm/u2P47Tl5C2lhulRGK5FA0v1X5TO6XqCoy2Nit1I7V0vWqgA/wRTq75iRaxCP/xERy6t433pXZj5OrgDSpBAI5+9TKcXdvfyJpBXeNuiSDJx/OsK9SVgs44ze2pZt+mDCDBfYDqvWP3scRJR+IB3HIlEKlgD0pGTS5HGNpJRIi/0Wx9xU2Lf+5rt26OMtgI0z+NGKf7ZyGu40bCkb491vc4pl3CJVaD3PzLs2UIOXNKiE1lVf94JXxgkMnBlNwxnReFz2wxBDPMSAx6348RL/fEPOtNrc8Z4kGoSF/g22kuFWyU77XftKfrWlWgDHFE18BcveG50Uriu7UnqZiUNkBWKL5VotpIjBIg728UwAvTA8oUsbEqhSy+uMpq8IehKCrBIy3uZ5+g0fL/4j
 LjZR3xim
 1oLpY8cscamJ2UcUF1T2+OWW6H+syn3xS0nG7t3AjAmT1QWuqfGGhGccgVYZi9k7FDj9KELYhhdvCtZNeL/pWRKCT5dkCxYjYgIKIQIPHlLxM0FOh0Joan/AiBI54oHt5b8k7MYqIWHXT8Ae42h39uuuK47FCHI74sWgAVygbuboB65NcpjaI7v7S0p2IcQQHghnoWwHwSNbcZ3QDnaeuVTXquRRDhSpVs9KtgQBoJ1TaDFGYpCTWiSps9oMwxxP+eolCGSQ0Ft9i9+XH3pKfxgweY8HmV3zBYLaN/MrhJsbSB1uK3IV1GVy43iKs1pjJdok9haGlSV5Q1VRTOSsC4p5cGQt5YonDekTZUjB7Tw28RsTlWG1ngDh2/SCi8rilWoscxgV9VDfVXcsVJY5jFxETVg1IrvFf9Dr1xoPV/hjOPKaCjGQ7e2OEdTsAX6A8YGcILsqc50doCp5QxBAlXSWpa+/TC4Ch8d261P+ixihBNjU1JcsNeWDpvWHzk1ocTV0YbOvVWlogHdyvKT+xSawUGk42pq45rsHq5P12D9BxeSQ+28AXSZSYyabT9cUy1Xde2+r3ZSXsiClhdulpi3hPjgWzNvQms3ShRTwqHDm80hpR67286xrh68P9dxbarXb3RXmC5rYWSMSKb19N5GmjT7x/L3K6zk4Re73DuOD5IPFjvbr2OVId7oRRe82eR0Uzmu9eb0nfGtVoc9+1C3qySqGBr5kRvGLTSttEu5dS5gI/S5nEdV3zzw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I will rename the helpers to damon_submit_report_to() for
submitting a report to a given queue, and damon_report_exist_in()
for checking whether a report exists in a given queue, in v2.

Thanks,
Ravi

