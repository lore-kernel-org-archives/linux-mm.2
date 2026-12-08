Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C3F1606A680
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7saSS8l
Received: by kanga.kvack.org (Postfix)
	id 444BD6B05B3; Tue,  8 Dec 2026 09:06:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 41C586B05B4; Tue,  8 Dec 2026 09:06:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 332C16B05B5; Tue,  8 Dec 2026 09:06:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0CD696B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:06:03 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 88E02A8B33
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:06:02 +0000 (UTC)
X-FDA: 85520989764.20.73D5452
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	by imf03.hostedemail.com (Postfix) with ESMTP id 97C6F20015
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:06:00 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=n7saSS8l;
	spf=pass (imf03.hostedemail.com: domain of her0gyugyu@gmail.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=her0gyugyu@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796738760;
	b=CQa0dv2YeLCevV+1lDmHy9agKtScFXvGW9oTHYfs1WZHvECmcL+0avPSDgghnRiW/f6XRF
	UmzPXGNTAX/zXGmg9wtZcZzgljkXSM5JlxGnrhSUXWjK1Psa34LCUvddAGk1lKVR0ef+sy
	6wXAYq3Ho7j7n1KmI33epMNz+YG7ei0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796738760;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=H8G/8nq5XcenVQkR64Sw6E08habeypU8KCYWni3HG7Q=;
	b=Wc+nT3j5LuDEX/hF89MT7dljB+rYgx5kaDPg/zgoTfhST3rLAzYNyGQPn2d53xjWh5UX6X
	cCy7vxz9YtUksT0BESbCkVYr2YSgRM7t6MXPAvdWvmA763PZB464Erkh3NrqBYDK6XWEVm
	Yawi/xTpqnAgCjvlH48BUFa5gmFG3kA=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=n7saSS8l;
	spf=pass (imf03.hostedemail.com: domain of her0gyugyu@gmail.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=her0gyugyu@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0458cc9easo46093705ad.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 06:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796738759; x=1797343559; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H8G/8nq5XcenVQkR64Sw6E08habeypU8KCYWni3HG7Q=;
        b=n7saSS8lW5vAHsddf6ijIvTKxGunJmdu55p/0DaTKhfX1OsKh1kxbzUoBq2lS4XE5s
         Pr9cbgooMTDNydG8dOCUSckJPlIf9yVpGvm/qbEUF/5z6n0PiGpKDRYe7t+CTAhRM4E+
         b+kqx1m+nxTQMu7aiqNAakCy9TlYiGMebdBe62FF4RdEtdU5F9xXtRVGtAQgRugVkboI
         rfWhXiUXYuDK4NzEzPC/sdaUc0GJQwJK3cs7gq05Pl6KMmtQqyvMqzLjRr5nDBsky6fA
         j4rHYC+J4xeBuB3yEj3rhl/XA+H+OMmfP1WrY7A+z0UnBjDvSfOAxEY870cHG0kWEuWi
         I40A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738759; x=1797343559;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H8G/8nq5XcenVQkR64Sw6E08habeypU8KCYWni3HG7Q=;
        b=1Cwd1kBaArFnhlwVPkubMfWWIm8fpIoWKnzawNy8aEmPSCccbvJjN4pWUUwreroRki
         xk7NUiOlm+nuqvxC1ggEVMgaf3c4foLnAPL259SrBppsrPV/EhgMFbQ4kp1ZyuLheBEq
         Ls+Z//9mEOfV153BY9iNezV8c4V++cxqbQ+JLsLhKgUcD1BgXYq8Rn18dl3qjOZL5Cp7
         0UqupSfpVIHeDWv5MAQzCbrtshMk/oIGd2wGc4zmEYSoGPACz9mE6xUaJntoPETbt4++
         jrW9IvHo3CQXCwuFPeaT/MVxMuK01w7EfySEuX8F6fplySolFPQA893ejhJYnvDj32sl
         5nZA==
X-Forwarded-Encrypted: i=1; AL+hErEZo/fRDiF4QgCs2WiN1bJ0HzAA/uedHyK+klzVQ2337IPPE1fiCDzPcXnRAVtzazwq93Ct8sMdXg==@kvack.org
X-Gm-Message-State: AB4q+uGCiJ/6TVAnLtBfNh1VjfgIjfMgbk3GX06qLVU7xeD04C2qr+Dr
	LEZvas+R5wuk1X1T8DaD9Snv2FAyVqvXAodFrOXkTsIF9wP4ZAAAh0G3
X-Gm-Gg: AZFdTZfNKeKO2s2VlVTYdG8dJBh2yV4oKbbcaA8cefsZbVG1WcMAz7O+VHNkMlOpqdV
	jvmHW0mD8VClB2P//pK4q1GUthHAmRtiJWPUCm/PkuFE9gwKwpPY1ofEAUfydUa2CIS1Qs4OPzZ
	esliQkUP55JLiRwUoM62OSjxvWGA8FxTqYHpjslZ57ARWFurk/KxO3Jft/wpyvy2x8wh/U+fXQj
	goItJz1Y87fdS3X3IJdSDbmMo/ndpg+/RcGH83dUkkHL08NRJ3VuyXdAImA7u1cUnVh4YHFGnsy
	0dJErYGaHsrMO2Cllyse90SMM86NaR19uLPgxOVaxqTbs8WW+Cf/ZUETjcaenszIGdBBFGA85JC
	1QItNYA8c/sblm2MkJnLND6MCoLMKwFH+m2PQbb+IZHj1qeGQBFFNicjfiKn5upt5+W2c5u3QL9
	alGH/8zpJrZZbF0SOYzwAMf3LlbSg076/vATvFtgEpYBd5ssFIXdmZUYPex4m5TY4412quETAxL
	+pRjHJwWeHs65FJAQQqbNHSvlW81+KCB6ZNJZRFvmUNaESki2ra7SNlv2bMl+k4lMRlSA/a/rxu
	x48XWRVP3qucVQfRSLt2Z9Y1FrImFhKY0l35ULcboDzw6oN+yKd9KUtQV6oc
X-Received: by 2002:a17:903:324d:b0:2e2:dd98:59e8 with SMTP id d9443c01a7336-2f1b9eb4cd3mr129535905ad.3.1796738759290;
        Tue, 08 Dec 2026 06:05:59 -0800 (PST)
Received: from gmail.com ([220.85.166.190])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e842sm71303605ad.4.2026.12.08.06.05.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:05:58 -0800 (PST)
Date: Tue, 8 Dec 2026 23:05:54 +0900
From: Youngjun Park <her0gyugyu@gmail.com>
To: Barry Song <baohua@kernel.org>
Cc: Youngjun Park <youngjun.park@lge.com>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>, Lian <lianux.mm@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 1/3] mm: swap: introduce the swap tier as a swap
 priority
Message-ID: <axgOwnOPFp1GHCCB@gmail.com>
References: <20261202084826.2131931-1-youngjun.park@lge.com>
 <20261202084826.2131931-2-youngjun.park@lge.com>
 <CAGsJ_4x_2NZd84G2ymDmVunM-w0O4bTWNvFzTYonDGpcU937dg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAGsJ_4x_2NZd84G2ymDmVunM-w0O4bTWNvFzTYonDGpcU937dg@mail.gmail.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 97C6F20015
X-Rspam-User:
X-Stat-Signature: 4f7z57bnfmof1tnon9z8fe56q1bnifsz
X-Spam-Status: No, score=0.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796738760-618783
X-HE-Meta: U2FsdGVkX1+ANjmFrkNGeHbn3+2Fw5PHOrO+cCGbzcNIaZq7kkGC4xO4NvPpJeyNSLtKOsCnFhTSMCICE4Fkhk1NeTQquMsRaOMeBQfXu32kBoAw3va9aj5mDaStVMRKU6/zHMOvc82Yhn+/g4OcAlIhRvuSBv9me65K6AUq9Vyd4ZI0KFnshTEH+vuL8nyC0fiTSxKQ94wQMZMQht0F23w7OBi8igpducoLhjJX6d4z75B2hpypmiQgCt5HZ8vqxVyBRx7gKb6RAv9YppOeTa45mNNz4vSW4Z0k5ZjZRmCHx5INhGJvwc77kmhhcyZ7QCf1ynEAL/h2waXh0srR8dG0pCqs4mkaspsi0mao4jpbnp1efo3iyF2Gka4rYgyvhoDgT5YTJJ6cAOkw2M4YUNkJbBnfCQy8K0EcyAEW+jfFt11c4kFt0O3DmdBD91Hxh2O71X5cPFMoC5fOCtyMqcdYTW/EgarR71ZeY+Id8FY7clejnwtYZD9JkzQjgzmoXU9/ORTNY+cwQHKch1VFXFL1ZY/K7ZNR3tI3VE+ZjPIMMb0/MXbKNXMZA+jd/Xjev2x5LJXMewdgakPyrm9qUEMR/7LBM7+0sMSsguRGQ9jNDO0qIFNPeJOiNQE/BZXFRZ4Zb3seIvD9Yu3GP82DxkQOMY1Kw7TFZWjfiQ0ZHyGaoJfWHDYTKGbXMvL1azzLn9g60LTeUfqfpkANedUFi5MWzaAM98XQxSwUleN6/enGtEufakdQCqqSSyrJyOq++ViE1ndH/HdsXrjcLNIB+A1MeDNW8jg+0mcZjrviiu92Ki8N6jy6Ihx2Yvwj7gkh+WeS7tmnzN296kQsCL0Oh4Q9v1bNBokffJ1nViImKGMnEstUo+Pl3P8j2Gwybo0TM6oPOj4lz3ssj/nd1PAChsThO9D3Rx9G70VaeThyhzaZIDjyS1mfI81n2lPeCYDgVXztW8enQym8k/sBiX1
 3QVZapXe
 EPpPClyq0CV5+sP83AH7H25/iMH6GLvLWUahJcbGGxCSoOQOxH18KjWnmtqtVyRsdfuJlRt3Vfg+LV48RcYFvyUWl0PXQEni5wG63xIMynp69B0bA4Y6r1STzcZ1etLPxb+OGcL7SFOhla9Jm4h35X5eIBPLi2Ir4djNCLmwNDHUQ2Ozbc2RJ8D7kM6EqZoqLXWTKWQ6CMpBbwZhmkTQN77xkKhteSMN+leaFsRnwIh9ERn92AVmgWjKumCmdk0hBT4JC9i63rKEBwkWGp03YpCgdlUMU7QpvFziRT2+7QlTKp50kgxeg0nYFElqKzWboRFMLQ9AZa/v5fa3jOOBD1Uwy/yadkuR9HDwh9YebjINOP75g98aXjnU/iFMHRPofb7sSHGIfggjG9TkQbAsE9WEoRypIhb4+f6KGi9pq3surD+Ae2lIWgpuEf+t5ADYBLVDY8D5/X4yAMg0XjTnJxxZkeS3z7QIVmGV2dA/b5u3fYqNNHtJ5VvhU86PJcJuPQz9fS5Q0PNr5YD66NOqZGDEF5hRvOSPLBxK22l9O7dGV+CIgcJLrSflx/rDqr4eGzyyaREffe9gzD1oxxeK4maXIWMwg3AouVHoJM25YjpQRP49MiGBgyKZQDzMeoea6TYqK5EFaH8AtNeRgH3hSNCVUsThvLRjm53ke0LbLNG5u4tf/RU3HzYthnXthi5xHXVQR7wmh0VaQX4R+WlYhscqjsQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 04:25:48PM +0800, Barry Song wrote:
> On Wed, Dec 2, 2026 at 4:48 PM Youngjun Park <youngjun.park@lge.com> wrote:
[...]
> > +static inline short swap_tier(struct swap_info_struct *si)
> > +{
> > +       return si->prio;
> > +}
>
> I'm having a hard time understanding why a priority is a tier and
> a tier is a priority. Treating the two as interchangeable seems
> rather counterintuitive to me.
>

Hi Barry! Thanks for the review.

Up to v10, a tier was defined through a sysfs interface. Here the
helper simply says that a tier is the set of swap devices with the
same priority.

As I have defined it, a tier is one group of swap devices with the
same service speed. Devices in a tier are used round-robin(possibly changed when we introduce interface)
, and ordering exists only between tiers. A swap priority already works
this way, so each priority is a tier.

If it still feels counterintuitive, could you point me to which part?

> Would it be possible to drop the tier abstraction entirely from
> the code for now? We could simply have something like:
[...]
> This would make the code more intuitive. We can always introduce
> a proper tier abstraction later when there is a concrete need for
> one.

After working on the swap tier concept through v10, I settled on
defining a tier by the priority itself. I think this also lines up
with the per-priority allocation queue from Kairui and Lian.

My use case would still work without the tier abstraction. But I have
been proposing it as a use case of swap tiers all along, and I think
the current proposal fits it well.

What do you think?

Thanks,
Youngjun

