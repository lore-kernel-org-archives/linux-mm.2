Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C9AB606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 23:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mv7lWQWY
Received: by kanga.kvack.org (Postfix)
	id 7296C6B05B3; Fri,  4 Dec 2026 18:19:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6B24F6B05B4; Fri,  4 Dec 2026 18:19:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 57A556B05B5; Fri,  4 Dec 2026 18:19:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 1FB336B05B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:19:23 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 033DE1205FD
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:19:20 +0000 (UTC)
X-FDA: 85507868922.14.7698761
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	by imf07.hostedemail.com (Postfix) with ESMTP id 1FAF240007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:19:18 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Mv7lWQWY;
	spf=pass (imf07.hostedemail.com: domain of dmatlack@google.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=dmatlack@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796426359;
	b=qlwUxXVjJTtx0eXZUFUXkE8ZhS9Fb/M4ijps5TLbW5ADrVJNfrcRHTLwheCB7nYR/013XE
	mOAXOXrideSq4COHP8rCxROBOL2BMoGAHdq5jnawXaNylwWKA602Sf4ic2rR9fHvJJy89F
	xsc78ju0tMqq9FGo0e5rJdOCdm9BSJE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796426359;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BU9jcQblcKB2wLI25o/UXrd5D8l9ELFkIu4EJD24G3A=;
	b=CkL8e46MmjJPQi/bli3GL+has+B7EPP3KABIQR24Qkro/dfzCa1fU0xSVag1dWe2lPdojJ
	2de7ytqXVP0jsyEOlgK48Z9HzHjgui64Obaetxh9QOZ3/+zBNiZRGvpqzxXM+fQ8tk5Xrv
	ptJ111YyxuvbYovbhOekvpmGBZfrgIc=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Mv7lWQWY;
	spf=pass (imf07.hostedemail.com: domain of dmatlack@google.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=dmatlack@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f01f296937so11270845ad.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 15:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796426358; x=1797031158; darn=kvack.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BU9jcQblcKB2wLI25o/UXrd5D8l9ELFkIu4EJD24G3A=;
        b=Mv7lWQWYoJTfVLlX030/JtBrVEGmqVAct8Ze6nRXRQWHWSbf3jgN0xvuYq/u4AFbFd
         zVRJtk6G53KeIaZgOuZPKlRKBym/i/1EijdFQP0qH/2ZxLUyI1lnw493knJhF2b9SnE3
         V9m8SDb4DzhX476RdojjgO6yobXFiTzpa1MEdHn9zjDFD3IL0/+5RfvvR3DtlpNSgWld
         IpHVMmkJ9HKzU0n0NQD3ZU8LvSuFeyJ94wY3D1SnsoDjLmpaIXJWCzUzAWALlMV3htYY
         UDGgZbFbyAkBWFEYfkjm97QUSG1GsAHZSyHXZ7wKsY5zXTywUxgr2tbrK04YKDzWlig7
         xQ4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796426358; x=1797031158;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BU9jcQblcKB2wLI25o/UXrd5D8l9ELFkIu4EJD24G3A=;
        b=MzRUWqC3Qt7bf3JF/fEOwFj9Gl2oqQJ/3gTMP4WREH4N/SQ7E0pQb05sPpgKByK7Dv
         9rrmTDnrhwX4+XWsWpw8fqroRdFxSeQQTl6eURJ8QvvoR+FWhxEMPZn29gMvoJF6+RSJ
         V9xG4pmVhCqC4b7FLgc92PYgzSL0uGnSX1DILlA3+5tsCrX8fXQ5M1lO08NEzYXJRy5r
         RhjWr5ddOpiVtQMD2LwlYGVwzYewxn9X6MD8yaCM5m8FrUxEx3KzjZJ3aHc6AxDnRBbi
         Q6WLKwz8gKCF81QT7NDGLlcl9h2b+qmgAXUpzv2TAwaD61qCSWShBpZOAM9fQA4JI3+0
         LMJw==
X-Forwarded-Encrypted: i=1; AL+hErGFegZfSXJFs1v5+q1O0WcL370UeHMPFIvt1WmWuAsGhY9OlbZqjwDkSI+GHUMLFsAWebDpeLg1fA==@kvack.org
X-Gm-Message-State: AB4q+uFBjAWFhnYdHMYg63xa7L3UqVs/xBptkVGeGYV9oYbZsP8HcGzF
	rhq3FW0v2HgKb9Uz+e/v/T2PTYCUT6zYtIdncHOU5XwCOlH5ZcdrNV4wre3RRzwX3w==
X-Gm-Gg: AZFdTZeeq/gCYrEyvGszOqliK/7dGzDdWLEiG7+dZnyM6RKPL89ZQvbVFiBtX6EDDCD
	1GbNd+RrLhBL79LXTecbaSGrWvD5ExOLNS/JiNGIycELa/hj/g6Dcqp5AQAbUPkdKWZNAEJH6m/
	gL0IoPLZYeb4DkxwoZGJkAOX+HzAdpkjoTB+eQpsBBgY+RLWohA7ZVnVFDM4Bulyl4jzi7rxeN3
	mAMOflHQJL5QqS3Duttuz57e6cOMYafxUYaer6rcuKQlG7t4RXR/XjVG6bNheh/s2gapwVQxuCk
	E5uBJAPYtfCGwcTK6K16UhyBfD3TaKZl+uVJ27yVdhP2uHnYUBh4+kHLJ4BwPsGZOurf5J2iwyk
	XQzTImhYOvrnsbkPcIFMF8GFe9LdvBtHJb+kukWKkKhckz4fo/F99APUdKmj2cc10X5sicc32yj
	xpRx1xUUr9TDSUMPgYuWVi2kpv8Z8HIZRe/8D71Wn4jzuW4WJJIcPBqQc3Ok1L8O+l+ygY+g2ji
	8yGvkz03MYhc4XvSmyczm8/ZIQ+sVC4lWjTTX0Tt6nvpPkOa7s+RGh8EVgiBfKx5qRuYn3OAhbR
	HXkPSsvHjf+FxZPV3pmyA+qF9bs4IfGbzW0VeuwFoAPLPWHximXxdKAeHi//pX7D
X-Received: by 2002:a17:903:9cf:b0:2ef:dc24:c71f with SMTP id d9443c01a7336-2f1ba22acfcmr32820355ad.56.1796426357407;
        Fri, 04 Dec 2026 15:19:17 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm19387825ad.46.2026.12.04.15.19.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 15:19:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 15:19:16 -0800
Message-Id: <DNCBZV1ZN5K6.1MC04V06PFBJV@google.com>
Cc: <kexec@lists.infradead.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-pci@vger.kernel.org>, <linuxppc-dev@lists.ozlabs.org>, "Alexander
 Graf" <graf@amazon.com>, "Alex Williamson" <alex@shazbot.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josh Hilke" <jrhilke@google.com>,
 "Mahesh J Salgaonkar" <mahesh@linux.ibm.com>, "Mike Rapoport"
 <rppt@kernel.org>, "Oliver O'Halloran" <oohall@gmail.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Vipin Sharma"
 <vipinsh@google.com>
Subject: Re: [PATCH v2 02/17] PCI: Add an offset-indexed store for saved
 capability registers
From: "David Matlack" <dmatlack@google.com>
To: "Lukas Wunner" <lukas@wunner.de>, "David Matlack" <dmatlack@google.com>
X-Mailer: aerc 0.21.0
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-3-dmatlack@google.com> <axKvTxQBpof4aS5u@wunner.de>
In-Reply-To: <axKvTxQBpof4aS5u@wunner.de>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1FAF240007
X-Stat-Signature: pekgmwdscz617mrg5a5c8r5cfzgmps54
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796426358-434407
X-HE-Meta: U2FsdGVkX1+pPtGhJO5pXHA5wf8MvzOvSg66vAkJY0SCWCX8QrszClfS8pwPSMYRkyxVZ0rz7w6/TlKAlafyqMAJa3A2w+1zkT2P2ZwaF94JAntGk/pKBU6jMkrY26Zy8SQl5J2pUY3NEKgBwKKrJaSegVJabbY40Bw9y1MNlNOe7WObuZtncPDwGhVDwbxowuEvdj5hMsHab4Ssz9W9MzEJq/Ckl/HeKlzaT2KATYuA4prLiOHkDwasUAF2jkaZgIid1WFju85aztvkgcp1KBKOEy4kRnlA6Q9tblxxc1dqe+2IgihraToKNQRrtlffBuFoEP6qS7PJHQPvwPfINoSfGspJ/wmwAzI5EsJgu6EyijczVqQqdqqO79tjnlu0qcaFQHYnN2LoQYC7JdkpexYPxyEp/YV7btIiSx1jOfXsWk3XFciLRHsuqA/DyQtKuMLfH4jekJsD8fFBK1O7NG2IrNmDZ21U/gLhzPqO2+WrJUWhFKfat9m+JZgkGDy8aWEYLnKZY3f1wLCjNOP9O4+S5O3DdSv4aFq+BEYPY98L7zYvOPCXv3y6T6iDsv6WuXAoY8UTCjc+nVmxF46rOJvuPT6jRUhS84kEibx5gxfmKrzbv4WQXEHAkinBXOXcOTOva+o3cMkYB3zKl8FUZWKpOcivwe9ePgEVMHpTQyxzmdMiGRlyvUZDqL7kNtqYn54cmnQu9lLrbdG2DdsvVyPSZzyVb0q94LKiSW2/ISC8PjQvweJqPTnJ4zhMEl2LTRdeizRpjaObT0S+rexWRGHFmXXXYKdJ/Nb1Vs6Vx5lWCLiQvyaY3kYliF4nNCgSQgfE+972qSO6+09bn0jmcnfpVtKyQPr14j2wQz/pZnrs7jAy55uQuevxVrCq7uJOFixCZNaWwPvAzUVABpeQkq7RSlhttrhgEIEqpILIHcsstxezgQJeGSdBE6M+Gk2wjGqhevDft12qTxwG0MD
 fxMiWbuJ
 gl597IUBz4JqLp+chYDb7WTRv3xMmDPkAtX2jxTCzAKLxihkBleGuFQHcMgU1Vkv3diAqW0+/TSOQPLhFL/aWGiog6b4hrbqr4I3v8fHb73hRkYx7Zz0620V0HitnJa+2n/K1hFUIo8df5W9DhBWmCe3wB2dv6GcxL47wSCtaDwdYwhxOmH276ocS3GV8kST2zOIZOnQ+5zGPgUMturIM626SFeTRWbzL/0AtViJpKSLE76bYRlsYtmvEynMu9caiTANAYmjEEmAID2mrq97+aLWkUNq01g5Epmknd9x3DB+xVh5DlWqja4dM3hK/o5u0rU8mDMYVKqgVCVs+CY1XE6HcMVgTb+9S3bqgEJijDDfLMyGzm8yHErhfbEHnfRrHvRbS7HyTlcxT6f12zPLfpovoVwbHe54OzmlN926iag5lKBDc/MK2g91eNSbx4MyDWU04ThRKO+BOVastzxmzz0aru2Fl/++RMJBGJbAsZS4co/egxISAHdGkCTYXVAHyBf427Nx1+UQfEjeupt+jlAblURzBTIh1fklgZyTwKvk8EUiOjXJNVwZfEFIzkIV+Ds4+neBDxFf6WQ39gD/YZgoh+Dg0dZSwFYyks7lSLIIg5Wnr3GoV6HQvvg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 4, 2026 at 4:17 AM PST, Lukas Wunner wrote:
> On Fri, Nov 06, 2026 at 12:42:03AM +0000, David Matlack wrote:
>> Embed the bitmap in struct pci_dev rather than allocating it. Every
>> device needs one during enumeration, so allocating it separately saves
>> nothing and only adds a failure path that every caller has to tolerate.
>> The values remain the one allocation, since their number is not known
>> until enumeration is complete.
>
> Pardon for being dense, but I don't understand the last sentence
> in that paragraph at all.

Oof, that sentence is terrible :)

I meant to say that the memory that holds the saved capability register
values in the store is still dynamically allocated, since the amount of
memory needed isn't known until pci_init_capabilities().

>> +++ b/include/linux/pci.h
>> @@ -334,6 +334,35 @@ struct pci_vpd {
>>  	u8		cap;
>>  };
>> =20
>> +/*
>> + * Reservations are tracked for the largest configuration space a devic=
e can
>> + * have, since quirks can still change pci_dev.cfg_size after the devic=
e has
>> + * been enumerated.
>> + */
>> +#define PCI_CFG_SPACE_EXP_DWORDS	(PCI_CFG_SPACE_EXP_SIZE / sizeof(u32))
> [...]
>> +	unsigned long	dword_map[BITS_TO_LONGS(PCI_CFG_SPACE_EXP_DWORDS)];
>> +};
>> +
>>  struct irq_affinity;
>>  struct pcie_bwctrl_data;
>>  struct pcie_link_state;
>> @@ -521,6 +550,7 @@ struct pci_dev {
>>  	spinlock_t	pcie_cap_lock;		/* Protects RMW ops in capability accessors=
 */
>>  	u32		saved_config_space[16]; /* Config space saved at suspend time */
>>  	struct hlist_head saved_cap_space;
>> +	struct pci_saved_caps saved_caps; /* Saved capability registers */
>
> A few thoughts:
>
> * The first 64 bytes of config space (the Type 0 or Type 1 Configuration
>   Space Header) are already stored in saved_config_space[].
>   Yet saved_caps allocates bits for those dwords.  It would be nice
>   to replace saved_config_space[] with the new store for consistency
>   and to avoid wasting those bits in saved_caps.

Agreed, I'll do that in v3. And I'll keep it embedded so that it's
guaranteed to exist like today.

Since the store will no longer hold only capability registers, I'll also
rename it, e.g.  to struct pci_saved_config and saved-config.c.

> * Conventional PCI and PCI-X Mode 1 devices only have 256 bytes of
>   config space.  Can we somehow avoid allocating the extra
>   (4096 - 256) / 4 =3D 960 bits =3D 120 bytes?  Or do you think that's
>   not worth it?  If you think it's not worth it, maybe document that
>   design decision in the commit message?

Yes, I think we can. Looking at it again, the comment above is wrong:
the quirks that change cfg_size are all early or header fixups, which run
before pci_init_capabilities(). So in v3 I'll allocate the bitmap there,
sized by cfg_size, instead of embedding it in struct pci_dev. If the
allocation fails, the device just ends up with no saved capability
state, the same as when allocating the values fails today, and the
header is still saved since it stays embedded.

