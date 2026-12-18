Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5141E606A338
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 02:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZjk7t90
Received: by kanga.kvack.org (Postfix)
	id 3ECAB6B0767; Thu, 17 Dec 2026 21:16:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3C4A06B0768; Thu, 17 Dec 2026 21:16:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2DCDC6B0769; Thu, 17 Dec 2026 21:16:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 0F8296B0767
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:16:31 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8BB92120536
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:16:30 +0000 (UTC)
X-FDA: 85555489740.29.2499772
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id C285480011
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:16:28 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EZjk7t90;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797560188;
	b=8rlxXRHHgXvmO1JZ1FBFgRd73RjbQsDfZ+G/hDJJX0EzS0SGMoDcJsxcFrSDRvi6u3u112
	+zmwQSuYIgIvvJxWf5zCL8/L2PRb05wQyjAhiEBl3hBfbNKfl6h2Ygdw/mllD7RAojvXV+
	L9MMU1GWdQqEy/I6mB8CzUqEpZJYBts=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797560188;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zIlAJ0YOQHQzd4AaNqWvbYaYB99+eocWRyZzIy8kQ5g=;
	b=q/p5f/h8J5EgQtqlAs47+OH7s1DOIi2eyUWX0dM3k25zwRLXpH2YDfWnIcBmHJ84/syoHs
	wmGp9LG3EIMBMshwzql1nyRfgf6sLjJeLgSgzZmcSwkgJJsfsv2jqLAXR4hEC8vZvshgv8
	asZqGq3o9409RUVYsq3OGE3WGZ6CW3k=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EZjk7t90;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EAF23409DC;
	Fri, 18 Dec 2026 02:16:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F41C1F000D9;
	Fri, 18 Dec 2026 02:16:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797560187;
	bh=zIlAJ0YOQHQzd4AaNqWvbYaYB99+eocWRyZzIy8kQ5g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EZjk7t90XcyAyNR0k1WuWudoxzJC38M+XEKi3s2lEKLbz2o5mahZ3mTGKNltYL4wu
	 olIZiV/x2R6trAWS/JlmlI1cpNX6u63KzlnpPHj2ZkByXoF0glygBwl7r312BX+kYd
	 JcCK/RurmrxGqDo97cB1DSzYj8jmr+ULlddseaqKPE3pibf1/2qIq+6bya2YXErQp9
	 0U76K7mEjp5yEcHQMLHkMyNZ+VxAvI6zw7EgO75VybNfGvs/ACg1WExMyn4JsjPAjC
	 K2smOhmeV2NzoH8sNrSL64Kew9UVVyOvxMfhZYnPQo0kWd8iv4H4/E6w74LCA8gzW6
	 b7qc3lNBOw5Gg==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 2/4] mm/damon: reject empty and inverted report ranges
Date: Thu, 17 Dec 2026 18:16:20 -0800
Message-ID: <20261218021620.182725-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217205845.42772-3-ravis.opensrc@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 4gctrgzjfwtq13p3odyaxbtwsfsihamx
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C285480011
X-HE-Tag: 1797560188-935023
X-HE-Meta: U2FsdGVkX19+I4sT23drkGtDac0AiY6nBdWE7a5FaT/+nhuuCO890OZtgqMi9acYquBSUm8baEUItIAfI/WToJ0pldklNed/Iavo3vQWarKtbsNTMDcSCreR4awNhQOiDc/Kd9HIG40EjXoShNFW2giZbO7CJbmWAdQXHnW5lT70n7Qo6mikAEq+w2idMCOJqTpnuvfq8xtn/Kr8effoyoS2nT/bsCVGmqvG6GapXwOzzRnuQ7GVAqxQVEOmPuZ1KOa0Vm2wB1eJTkJzCbERO+oy/WXuSOD7CUbvM5+JURl3Nz8XvDTPzTO74//XnjJ6Mi2u7oHszmBRF+AJWu8qL+bN1OkS15vg+nKw11DbC1+aXS0fAFKKqW1z+hHbdaikIejPLqiJfoQWaqWI+sVpdRAaXnPpevi1vjccqNK2LBpkYe4XDzyIC+4eSIrhKubiJY1AF4JYF5yulEA8B1jr3KX2ymuNRJiT+0Fg62jaS6D+eZ6PA25+J2y3aiZc9tOcELepXqAy6YxFuIWN8Y0gloMiIPyzDpWjuR/MD30SGSgHCik25SK0qIEpGi9HKGwy+FsSqfm0FekwGEAGBNpbYsNOjuCLQknixs3CRjogz7i+51lCk9Hmxnss4hW6rmoH9PegDquBE1m17rB/MKl0gEtGoTOGu9b9B/dTwvS+mVtk0Mem5JDOLoVsehV4jL5dnpiNmZDdCp9mXBS8/+EV/eNhntRGRZQQKwWzxTNEVIgsikooJ87iqiDro2qoJ8LQ2NJVBsjx9fKr5jCHiwZSjbgL6Wg81WC2s2WzWWN8UcQBWkRqZQdtKXPGs8mkBG1sWfHWYwy01AEUITMO0Qiz1w/a5qIHCG24lZoEkNn+podp55aCFrk5n6l3ZSATwgOOpoWXuqoCywcWkSrREZEzlW+9vJPodVh+gN4N0ZsPzoGtU7KYMjXf0t0WAdDWzMJ2G4OSrcXgyLHN7MAYzvW
 L7tthBTn
 GDMpjeyRUBVJlS7BCuSlWuCEGABIgIB9JSzz4S0MWCkW25UrpVkkrwZ+iWQoUhX5yx0538YA3TrWtAzHJyreeW0lD+3zAPuj0DtZ67px4MoseJrwB+pcygj1eae79z+m5LXoPd9J+EW9Vu0140ym4q3lIY+fqEc4qAFyRJbDlwrMpCWettZwhhkdaq2B9TGTuvbIO4cS29mVNumkFtlpBZ2An8aNuKF1v7z1zpOeOfUvbAblnHxuPiyhikZzKlRLiTKIuWsJhK3iBG7jiyUzuDw3fYVPVt6PsxMIXZEFwnsQJMq8WEp31Ewckf5uDfOgZeoGQAsKROrGgB8a9r/TpCXe/d2b5nhrjHbQRh+/FFEUfbeqXFFVq7405V4rG/mx8zBV/5DbjRli/Ex3ldkLi8JXpFQN34avDdl2ol/H1zads/5WPrh75/W6XnIn9LVBGJK/ekQdKTPpEdguzKA87v88dFg3IKWs0+4PowsWkydnOK30QH9mgDyV5BWpvEYx4NcHdPfgBKLwQLCFJuP20K1wtow==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Ravi,


Thank you for this patch.

On Thu, 17 Dec 2026 12:58:43 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> Report submission accepts ranges whose end is not greater than their
> start.  These do not describe a nonempty interval, yet consume queue
> entries.  The manual sysfs producer does not validate their ordering.

But, I find it is hard to think about what real problem it can cause.

Sane users ain't pass such inputs after all.  Even they do that, DAMON will
serve those as requested, without a problem.

> 
> Reject such reports with -EINVAL before stamping their time or taking
> the queue lock.  A range starting at zero with a greater end remains
> valid; this check does not validate physical address resolution.
> 
> Update the DAMON sysfs selftest so submitting from an untouched [0, 0)
> producer, an equal [start, start) range, or an inverted range is
> expected to fail, and verify submission succeeds once addr_start <
> addr_end is set.

I believe this is nice for the user experience.  But for users having sysfs
write permission, that level of user experience is not really needed in my
humble opinion.  Meanwhile, once we add this kind of behavior, we will need to
keep supporting it for long time.  I'm in favor of keeping the current behavior
as-is, for code simplicity.

Please enlighten me know if I'm missing something.


Thanks,
SJ

[...]

