Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 821D6606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 02:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZefRUtlz
Received: by kanga.kvack.org (Postfix)
	id 70F306B0773; Thu, 17 Dec 2026 21:25:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E7706B0775; Thu, 17 Dec 2026 21:25:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5FDBD6B0776; Thu, 17 Dec 2026 21:25:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 38EAD6B0773
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:25:39 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 685A940539
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:25:38 +0000 (UTC)
X-FDA: 85555512756.17.B7D9004
Received: from mail-pi2-f7.google.com (mail-pi2-f7.google.com [74.125.227.199])
	by imf10.hostedemail.com (Postfix) with ESMTP id 8669DC0017
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:25:36 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZefRUtlz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.199 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797560736;
	b=ld+0klm1w05WG8AjPYljUtK4TTx3y1sfZMK/SUAmUUwBLlpgRbkuazLe76RtDsAOUZQZ//
	OfxNddjeSFkconxYP5YVELHeifNZepQivCilsXVoJww/IQpG8x1TQxjZTSHB4PePaL3VXn
	F7GxkpfwfKWS/wPrszWSA6UVnzeJ6Eg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797560736;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=patQyG3JJ6jmoYHk5IyFQsJaVK7IZbDFSi+0JXNUaXg=;
	b=r8JGCjno+aXREX2Bar9qMSoBWf/lrdpHUSVyCQ+Sk9rzoae6lqDOtDyrvv0JOhLmVZUqf/
	YUSQlxvJ1FMKCuLO5tPEt3lYWrxzyF6ckqsxYW28yi2dTbFDDZa+0XsOrVfQLWeoYJkSMT
	LESSdL0+A/dzR2SS12cqfGI/JXGjXFU=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZefRUtlz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.199 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
Received: by mail-pi2-f7.google.com with SMTP id 41be03b00d2f7-ce1ded15ffaso359650a12.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560735; x=1798165535; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=patQyG3JJ6jmoYHk5IyFQsJaVK7IZbDFSi+0JXNUaXg=;
        b=ZefRUtlztuiwFMC4cICw8ZAqBio8UZPvpMPPW9cTlGJK71+b+XT/Fp4HlN/JslPVNf
         IqXjaJDelJxHCjbXORzZ80o+ypl+TYSUgRNVNeLM7GcPgUM3PU7cB10uSrcARhxjUkZT
         j0UszOwBkXq2e9rOoNfDNC6WikhqJKAR5C29IVVXwL0wkvYculnQFtzIlOdbMCyW8RT+
         wEfF/YASRGUb+LfLXFVg+ErWH2AcKukab6YhJFPk3r3KKR21lKM/xt6xsgfnLRmFOvC0
         6+a0xxs0EXWyNmANEH7mvarAtuelUaoNk6KeNrY+yIletLbs+Nj95d1fzOOBOztXtkr6
         ehrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560735; x=1798165535;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=patQyG3JJ6jmoYHk5IyFQsJaVK7IZbDFSi+0JXNUaXg=;
        b=Axd52F5IDmS5F4X2tssHlt36BZKMpThukjnGbdk6jYs0fWutyTkyexkuwxg2WLCzqW
         wgdTqy1Xxtx7/DhQWAwbOYyKYiZGmXDgJ9kOFJCJs7jSC6w6yGj9T1YEvSWYXfwZ11t7
         mkQ+bDW9d/yT79RABWqDoviVK32ZzZJDJ13zB0kgM8ETPgO885rV1lr8VxD9t4CeZmWR
         DpADs36NvOyzu0NxamqPiEmtasZpXXOhA+StBzvIycFlmTUYa3rZFSqyOCkBLedkumzA
         rLbbIXDQYsymGKtICzBr4qWCv+vGwsDqzmf2LW+Tkcwn/kyxA6DgwEghz4aWA1rgs0j0
         71eg==
X-Forwarded-Encrypted: i=1; AL+hErF8sTIm3f5aFIXPP4xqOfgPau2ttOP8k+wAWER5C0z4kI4eP695vSkagSO7r/94yrb/HCj1Lb4TQQ==@kvack.org
X-Gm-Message-State: AB4q+uFHuZzxqQSXxz+MoIMzPOO+APDCDXWm+8o4z0Ou+2uhbdm/JK5G
	pu4fCrGfuLGtKXB+S7k3ZZLD5d+RMn5jDdzxbb4k7wf3qydRJaYqamm/
X-Gm-Gg: AZFdTZem4x133900YmUsqHJ4H7dGoRnxDSmKvcCVeO1XFigevNHvBVhpNV+sw+vrvA6
	dUIpCjE4pBo96UG502fIR4XFuiAkuLZED/rJvIvR+MSrdqtUt9mi9m5H1IL+tCu/PD0WztHAtdq
	9J71vjZyS63U7C7BHFYggYCm9sIn+4w7GBVSwYJw42OOYD3BJ0P7GITcAYAeOl/d2lweh/GTlQV
	IUvGX2jdn/5clyIP54v+Esroo9ThfaOrcWtgx1pY1nw27wUCGnBGDhlsMIXUwENWhaOoCZR6LHp
	VZgMYpQg7HGOKc1PLkVN4NL2xtwIC2TNLuZeQfI9jnzMQHtMMgaIRl+6hzsD8M8F0YJeSpfmuAf
	s7uoX3qQ9TeIK2zOv3kS73LkYkQeeUzSL+wEKjhalo1eQOPAoMaXcxHoTkvikBVRxkl15VZukH/
	/KeCk+6ySGGlkSSkTKa/XlhM8fIsMhNbytHb01S884CMscsuWo4hmrN7i6a7dsSnOR/Yod0Vl09
	/GHacVxgLdmnvIr+nKXue9KO2idC3MDYrehfJqhMbjs1Zeq54UcvDGqzakOS7WXCwpojD3OkcrE
	Ljf8g8/UAa6jputd343X/gDToM4qUvaokgk3GhhjcyIjGrxqCA==
X-Received: by 2002:a05:6a00:1d8d:b0:8e2:b9b3:594c with SMTP id d2e1a72fcca58-8f211fcb847mr2719073b3a.44.1797560735215;
        Thu, 17 Dec 2026 18:25:35 -0800 (PST)
Received: from PC-Lenovo ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5a0b12sm9913876b3a.50.2026.12.17.18.25.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:25:34 -0800 (PST)
Date: Fri, 18 Dec 2026 10:25:19 +0800
From: Wandun Chen <chenwandun1@gmail.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, vbabka@kernel.org, 
	rostedt@goodmis.org, hannes@cmpxchg.org, akpm@linux-foundation.org, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, hughd@google.com, 
	Alexander.Krabler@kuka.com, liam@infradead.org, rppt@kernel.org, mhocko@suse.com, 
	mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	vincent.guittot@linaro.org, dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, surenb@google.com, 
	brendan.jackman@linux.dev, ziy@nvidia.com, matthew.brost@intel.com, joshua.hahnjy@gmail.com, 
	byungchul@sk.com, gourry@gourry.net, apopple@nvidia.com, shakeel.butt@linux.dev, 
	pfalcato@suse.de, jannh@google.com, riel@surriel.com, harry@kernel.org, 
	lance.yang@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked
 memory
Message-ID: <aySY0jrZGreL6wat@PC-Lenovo>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
 <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org>
 <ayPyoqXi8Z_zhnge@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayPyoqXi8Z_zhnge@gremlin>
X-Stat-Signature: rajmgbz56u86q76gh6xxpdn1jiodgk75
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8669DC0017
X-Rspamd-Server: rspam07
X-HE-Tag: 1797560736-928571
X-HE-Meta: U2FsdGVkX1/uLmpw75dfspmewGdWgxXeV0/V9ho8xE4j4GfM4IPhiCqy0/NmwoePeb6xHh489+cQFxS+ys+vOdsn8eucCPBWyhfqqpsH0Gwj2Bm85pCYSTniLRYmul1zv9F9i1pRejsJetvEh6egTeN2OT51bcpb/S68lQoIeaCQtBWI3xiGGu5stBINoCY8PhfeEnpMkILzDMSxgzD9V3LnNiS4N9WDS6dZTsRGvM3x/OYt5E16Yc8frdbD/ygJTrq9+/7CPhEImCHqtenfdRWeQoCoPAfXVIzfG7li1bCvaqkt34Blj9olzj89czGSBapmF56tPQuh07RMYia7OiegQjqaKnxGiCvlewYJW738p5TJin3igVpr82eb1AujWH7mtyFiv4X5Tjh2F73m5kcaCRMisTc2QEp8ZBsqpHb9669goI2Dx/uV+jG5M70TDTRtshJKlnMnQsZUzgxx8goYcwVJJ7GGHi8ZL8+WQ18j/mWUxvTLIHQYrufMw+mtLyXHL4yupE7YVJbSzDOil5JJeVkZnXXE2AbBHcozfSFSScbqXMpqUxGnU3PHskaH9Wte1WN4dKzqY7WkVvenrvhREngPVg4FAMVgy4BQxNn6oZ3lGNbeqGZAlnIvPVqAgWmnven6nWg0NI4kj4ousPELFFNvbLP7cu6SMn6nEnPyjUIzri4Ndw2/JnoFXHlBJihweobNUp1/jSot1wpzA4Ny9VE/Gz9x7y0dMBxZMHFfR2lRESA7j6NBh8o9sikk3RHYfgjPMv22+2IiDYz4OSB0GD2BoHGZxsKVxzzqiYplMPcfk2g5mcWadAIkYOnmw0LwfLVswZ8dkierJj9r+82AbOgc59VpWcaqjE4kWKmaY/G3zosqWzww3GyAVTkLwd+/iGjSWx2L1JBYXikqi66C7LZh4kqD2ZDcaKvgmvyOheRwgAzwNFrc5zo8W/0Ry1w+SqYH+lYXfjP0pVC
 i9f5CBYT
 xn7H9IeUu5jLxfn6kLcd+VNaGiRBr4Ea+es6bpM67G0QVGTrxXnzgyhX903bajF74dhV6a6q1wlj6OcVw9eE5ox06Y2OX+e2B5O2Fvqt/3xAKM+levg4Us+VCSsK4YAp77lX5Qx9gOwAwG6aqB1Wh7o19XhTGLYJW6ioAq+r0UAPNbteW4S5GfoFK3WcyQNopLzykSzSrSx4pf6LbGWiqcAcrdLK9zGfcWfjf2EBPX51E7Jplttg6bGRWSx/m6PYeVixncDfmcvE+j+xtOqtLfolc/MCpSKEho7A/L0veXb4yuLNNwtTGZ/sHE63FzD+WByH4Ce/SdTdFyYAuCWFlnA/L8QgA+OCs/s0NFppbjiLswnBlJXmPCVsncZGWqdNVLIjskX0nFhwr5sJCQJVW+2kM0qe7z/zibcnXIdrXhkEIqSuJPB5QwgorNNVvtZRqFb9mgJdyTSbBybOryux6JiQv+OL9Yo1sQbzakkzCwmP/sp6x/EaofraEoHnsmTD4fC8YnCLv7GrIB8IOHaqMFxqqZYhSlSvMI1NyTAgWTohBp4bQ2KKsvNJn8GqUalHz72PzzrbhCQyLWxMAR23LWtAG6RfJbh0d3wDhgjiOhG+VmLZS5bDXSxG/g8LDIW0hV6M2dZ+eaxmOVAM1fF1q7IyJUX/hwLBVW8MkyamqjyG5FNLUQi+sqpQ8vahRaUySy3UzwYjH+vXHCcKJGsPPpWGb7Y0Jb/n7Odw672fOsnuwcU9Ac3W/zIRApGjIfIhLwa5LCFDPzJNWzzg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 02:33:43PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Thu, Dec 17, 2026 at 03:32:04PM +0100, David Hildenbrand (Arm) wrote:
> > Why is this so complicated? For try_to_unmap() we already have we already have
> > TTU_IGNORE_MLOCK to decide whether to refuse unmapping in mlocked VMAs (and to
> > restore a missed mlock while at it).
> >
> > Can't we just mirror that for try_to_migrate(), and fail to unmap / install
> > migration entry when walking the VMAs+page tables?
> 
> Agreed, but I think the more pertinent question is - why should we bother
> looking at this if the author ignores feedback? :)

I have no problem with you disagreeing with my design or even
rejecting my patches. But I don't think the sarcasm are necessary.

Can we please stick to the technical discussion?

Happy holidays :)

Thanks,
Wandun

> 
> --
> Cheers, Lorenzo

