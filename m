Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92318606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 23:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HCEeb02I
Received: by kanga.kvack.org (Postfix)
	id 3FCA96B05B2; Fri,  4 Dec 2026 18:22:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3ADF36B05B4; Fri,  4 Dec 2026 18:22:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 275406B05B5; Fri,  4 Dec 2026 18:22:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9BD846B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:22:52 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9BBD6160656
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:22:50 +0000 (UTC)
X-FDA: 85507877700.22.373AC8D
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	by imf31.hostedemail.com (Postfix) with ESMTP id BCF5920008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:22:48 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=HCEeb02I;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf31.hostedemail.com: domain of dmatlack@google.com designates 209.85.210.177 as permitted sender) smtp.mailfrom=dmatlack@google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796426568;
	b=m4MSLt7yGBS3/ypgVEvGaRgJb5QqKjLOWFP8zUgF2ZPiB4WLgHIXCbDmFNB0GiZ9+/Tf5/
	NbATA647CY/UjuWtPmjh5T5E9leUW9cb6TctuVZkp7Uqbn/mivMfZV4asmCBvdtqtu+XRx
	7UxJzLAkbEXs4mRHJV5NxjEr5UkLUVE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796426568;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=egEB4tqKAmYu1OVv3TLkXydv5XcabfSGoUbOmkXHZ48=;
	b=CdiZJa3YZxL9LXvfPj4tJrix3FomTpMhpEvgfclmpJDzgTkWh8QQUJgwrVq9uYlNGMCgnt
	PU4/Hs6buRlxBrX5lh2NHpS8kppqbpYhh6W2huLXWFPsdONfJH1UIReL2YUfHlwBTLjgcd
	rLRIMYSj+hyXgHLU6kqBwLxXYtKuhzw=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=HCEeb02I;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf31.hostedemail.com: domain of dmatlack@google.com designates 209.85.210.177 as permitted sender) smtp.mailfrom=dmatlack@google.com
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b6b22be970so664391b3a.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 15:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796426567; x=1797031367; darn=kvack.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=egEB4tqKAmYu1OVv3TLkXydv5XcabfSGoUbOmkXHZ48=;
        b=HCEeb02I17cU5FATYf9g+Jqvc8ul10P6BFZa6gZ30gYrxKMjWi/IyRWdmfWh7NKzyB
         UQlB8lFL11OaH4y7vItY7nRu2HVa5Fg/w2BQYTYuQTJPO7JeKSNns+aSErvi7wpyjSLg
         rNaBTZdWqJyku5vUZzAxKyehQ5L1jMA2fAOMiZ/nB9FAGk8wGSc8wTPW9m6Y95NuhOAo
         79l/KUPUuFUxutpKCIyYkIdaLytVPdqqRNDJlrRgFMwPOAHG8XwD2ZFgiVJQ8KSFebqx
         RSuZwVmQVMtDFYxP4ynuE4I30v3+u2xPqeMh3ILRkr2GohPwUwjIiGst4iamXzDwRat7
         xHdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796426567; x=1797031367;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=egEB4tqKAmYu1OVv3TLkXydv5XcabfSGoUbOmkXHZ48=;
        b=0xbn51meCtsX2gHrTzMVWJ9vyn+oVc96BEGKOcDLFqlTD7C6t6wRc5nmGR3qj+LoOL
         vWY0Davonff004FKGY3ssr15OG9fOI/LHAFD6BOutsy0Xd3CQj3XpAXISpfiMJknDCKW
         vSGjqKbErJMx4V8AuWRXZluZyA0R1jSt/wNk/gef02SCqLqPdrWJ+n+B0EZj+Zocf8+i
         ZyBVW5RXeyXTW08FHV2KA5N5pzJHSF+nzO1FMpLlW+S7Ii99YvtX9lVm0U2ZJn0f6dYt
         2c46MNv6WwxMju5//UBTZ42pg+bBellJy1cHz7fgrGb0DRMD5OPi7eleFAL0RPO2mOPH
         n5eg==
X-Forwarded-Encrypted: i=1; AL+hErEGZMQ6BS5wfg2b//egfm9DkG1nDPWE3Hyr8wFhyRAcaNEVbVU/yq1lxhITOvHrPdlhNf30ja6xtQ==@kvack.org
X-Gm-Message-State: AB4q+uG8yageHKf31+9laRCT6ijO4UTyzx5d7wuGSluPugJlpT3ZcB9R
	SSGqyE5y+wtwdqvLHXi0DxMyZN/9jk6gHW5dAXWa5yAEGdj5G4tF7jUxjxikfBbTBQ==
X-Gm-Gg: AZFdTZeutHojpmKYe3Rml3hJoFJMQ5XiP48sBn3TTkg5DNVrkz4ormS8I9uA6vwy0yZ
	vWeGCLmgK145EB7eqJGv0V6/AUu6Fl/gLdNu6PL5XWOJHsd4u95/HHkBKZzc7oNydLsyo66L37D
	2xp0DZt4TWSHwkgfKCunS5OsJ+WcUVxpxnmAQMoDV9qZTQNbaZtZRUXF3ecaQINpKXN7ieMy26X
	4F3m+Hd3Wjyyt1zkgZTmkS4NvMoo+Ij93/OWPeSWd6q1hlmME7nsH+egVDOPS4arBEqYEz6VX4e
	QUHwFR9ai1dWgrfZ09WQdVZ2TguRI9XUg5kDPz6nJaNSLwQUoFhVYFYLRqXobW5dlD6VJOvybqr
	JW9k2VjiBErYPNstrgwzXgw9s/BAdgBTZHF2tZTq+AFjiBnkhV7XjpIfVZqKlxki2xzdLYdfTvT
	VEZzF5spUrHJiy3zvFGwB0XR+n2WDBq3PLfhPm8tnfdHOVHpwigLK4SFC8sNq/LfPiC5gXgEO9z
	Co9YvDz4mZzGwjS/CoTOr7SpvIdItYd+883aT0g6UXYOtT65JiT7EYYFSOoiPrO/RPniHo8zuqz
	rvA85F3XB+RxZcaz6Q0HqSWrtGwpQ79VDcsfwNl8vyIAO3Zfvl8qZ8YDEpmiVv9sdHBWwCHEtdV
	tJJQ13DYl+Q==
X-Received: by 2002:a17:90b:2d81:b0:3b5:35eb:5ea4 with SMTP id 98e67ed59e1d1-3b5e06a6759mr2859429a91.55.1796426567083;
        Fri, 04 Dec 2026 15:22:47 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166af840sm651056a91.2.2026.12.04.15.22.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 15:22:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 15:22:45 -0800
Message-Id: <DNCC2J72O3PV.1QZM3C8BV4RFQ@google.com>
To: "Lukas Wunner" <lukas@wunner.de>, "David Matlack" <dmatlack@google.com>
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
X-Mailer: aerc 0.21.0
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-3-dmatlack@google.com> <axL-e_DkBm68Osg4@wunner.de>
In-Reply-To: <axL-e_DkBm68Osg4@wunner.de>
X-Rspamd-Queue-Id: BCF5920008
X-Stat-Signature: pgnjnzub1174umm4xujxpucewnxn95pg
X-Rspam-User:
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796426568-785601
X-HE-Meta: U2FsdGVkX1999VAv2miWIloygKUOWViSPR/pZvpLpgb8/d6nXALz+W1Xr2z7U0rXtC8MabfVKD5l6AeUH1k/O2BxlmRQq0mvqJPcAyIYfsmZRJcb3F0sic8OmhwL3SznKdo1zHplZmsAl7tAPapwHhycYkEW6EbWGpJ2e1THah8nzg6mhQJukoXHO+94QinvxBAv/mdiFOgT8HFlHj4oYD4ARHPwUzBWzKyehIUFV3Gy0M8IEFauDzoPOU2vNCLWblG9sdARlNfFayeHbIpLPZR9aJP8pRp7gdIA/XDevkKyx2+gH1g2nwewFe8BRtfX/+gtGUrzAYyfOtDxeQLZ+IrwRAKm231rTix7ZFxH955lNH6sYuuhajSI/NGVpj8FqE5fcIJG/1w7cKxitv0hy6PQhC36BXC+1uFRsa8JWNOi40mIsol6IgShyDSONyckR9Bsj++HtVEP/JxhLoJ2EQyTXVfye7/BQNMVHWzPucHQFND+FC3+pt4K+0dh95YWxfrIu3s95suxMCyPU3XgHMFT9QwKJmcRfPb2jkewqs66uOu9niAFWL4xIw9mHzlLtYCUfES9udEw3GFH5K/S2MBRiWYVXN2XE3pFsFwuGT0gOMmWtWXVlBb1ryu8O47QxPIunGBb3YgaU2OXwOfKybmfuTuUCyanh8AkLlLKJQ+7Y+6O4gJXIZTxauK3bMkJK2hrkrIuzp8dKvxfSzn2DvsDyc2Ok/5JD0c3M9GzvqUHEuHhOlsIv2GV+OO+srwsin8kvgUHsUNqIt9l6oBs5iysrkFV+3RvEBez63cMvuzLS9CpYbYNw7IzIlmbDx2g6UJnU/yHyDCIf41txhBrjFGnsYXd5dMg8Svd3b+9NwatBL4EGedBuuVAuM5GDQ7uY0+cfVt2L65CuqECOXnCC+5saFIiAsQAw9AKZJjhgpTBYm/Pzu3VYqErTBvASQ71LQwQeAaTG4gPEhV8MHJ
 gcfyWfDB
 XCPfkec+JqR5oJHLZp6ucOppgJeSdgcRoIzh1i4bFwHFNstKIqmoS20r+egxWCrtsG0flztZSKLbV4I6BM+efnPqrUnseG7tPZa0ePM/RIAYwzbTzO8bYiRcMWNeoAtIXv2N6xPe49sAF1l73MLR1fMbUq/H28YxUeL+kNw0aABHSlMQmOSAuas6ZcOGyFwzo9mB7/FWVBLB7cEul0zp22fLJdman41fuR1bfJ6vQ9MiQ1xUsnyVyGtEgJTFLzJHc4Lz2G+3pfkGYNYGXS8tIjQ9OIqdhy/NjFknhInw89lyKEH+Yj4vpfSC/UqiOrt9VQX8vxSyMZ+z25LQ+bRndAOSEkhIX7SVmdWoddMeDsZR8CgNqWG9OLri159iZ88UL3HHjT2KgyEA8aqz0n+lglN3HH8qGXWmglnin7tEIlG/1NJTFH1fzZ74q478bhrbYA+4e+4QvnulamT5bVvz7TS0524vgUydLiuIf7DqeyzmHnehx7doAkqgjg759opHZExZYz2f2b5ef+fj9ICt3EoNbcN8u3IasndK5qX3AGgsS5p7LwMR2CM6yYHUOSUdyI/EtsEe96DgSh0tDq5Apl/BszjhocrpMamutQGfA3zkmr6GBSZDgug0h2Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 4, 2026 at 9:55 AM PST, Lukas Wunner wrote:
> On Fri, Nov 06, 2026 at 12:42:03AM +0000, David Matlack wrote:
>> The store holds capability registers only. The configuration space heade=
r
>> continues to be saved in pci_dev.saved_config_space, which is embedded i=
n
>> struct pci_dev so that saving it cannot fail.
>
> I'd prefer moving saved_config_space to the new store as well
> for consistency and simplicity.  As an optional optimization,
> the saved-caps library could skip the hweight and test_bit
> operations for the lowest 16 dwords.

Agreed, I'll do both in v3 (more details in my reply to your other email
on this patch).
>
>> +/*
>> + * Return the slot holding the value saved for the DWORD containing @of=
f, or
>> + * NULL if there is nowhere to save it. Reservations that do not fit in=
 the
>> + * device's configuration space and a failure to allocate the values we=
re
>> + * reported during setup, so return NULL quietly for those. Reaching an=
y other
>> + * register that was not reserved is a kernel bug.
>> + */
>> +static u32 *pci_saved_cap_slot(struct pci_dev *dev, unsigned int off)
>
> Documentation should be kerneldoc-formatted so that it's recognized
> by cross referencers such as elixir.

Will do.

> The "slot" terminology is a little unfortunate as it sounds as if
> there's a connection with struct pci_slot.=20

Yes, good point. I'll swap "slot" with "ptr" in the next version.

>> +/**
>> + * pci_write_saved_cap_word - change the saved value of a 16-bit regist=
er
>> + * @dev: the PCI device
>> + * @off: offset of the register in configuration space
>> + * @val: value to save
>> + */
>> +void pci_write_saved_cap_word(struct pci_dev *dev, unsigned int off, u1=
6 val)
>
> Another naming issue:  "write" sounds like something is written to
> config space.  You're actually updating the saved config store.
>
> Same for pci_read_saved_cap_word().  Maybe "store" / "retrieve"?

How about get/set?

I'd like to avoid "retrieve" since patch 17 already uses it for Live
Update, where it means something else
(pci_liveupdate_retrieve_saved_state()).

> Aside from the issues mentioned, this looks pretty good!

Thanks for the review!

