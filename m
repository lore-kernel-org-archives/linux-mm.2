Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA3DF606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FG4C28vd
Received: by kanga.kvack.org (Postfix)
	id B480A6B065C; Thu, 17 Dec 2026 16:07:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B1F386B065D; Thu, 17 Dec 2026 16:07:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A5BCA6B065E; Thu, 17 Dec 2026 16:07:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 852626B065C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:07:07 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1176BA7F54
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:07:07 +0000 (UTC)
X-FDA: 85554710094.09.E998F91
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 6A99E1C0013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:07:05 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FG4C28vd;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541625;
	b=X1eReopYbTMaQ2eoQGpRYzUEEMeZXa927/86SwLhNOawcNoBfIxgimkfp/JYVWfXf8iJvb
	x2rsCMtdYqC2pSTMPo6v8nwijmc8NfxFXNIQTGy8J4wdUcqAlxUCadwFMdw/5YX+AekZkg
	CX+zPHGy+r4MNtAqwD9EwZFzw7zVym0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541625;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=K0PsG2bOW2TO3szdRR5Sgf/L6a+XNs8LJRSKMi7GBrw=;
	b=WAav0MUUtauyaTmFrNrqmRULPkwZAbXbCMjfhQf+/kPnbaHOPoVRL48Q2EOfRB4BRFXutZ
	XYbK8ykvrUz9pMe6ooyIpGD8H01m33P//XORUtJ/fVNEQhvf8I8rrSLjWDjSHVOIhNlqkz
	8+oOAs/zDFMs149vQ4q0yhKhwVT9Kxk=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FG4C28vd;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 962904570C;
	Thu, 17 Dec 2026 21:07:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2862D1F000DA;
	Thu, 17 Dec 2026 21:07:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541624;
	bh=K0PsG2bOW2TO3szdRR5Sgf/L6a+XNs8LJRSKMi7GBrw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FG4C28vdgkhT9LMc80rAvcUPlj7hvdBD6dWlwmJyr4kbH5+Kb0MY9lTchq7GHGvh1
	 UcfEkWcz0A0wMtHO8uwd0UjfBkke/quYykxPPgmixkQEwYBulyEwx0dNm0+uhovOpw
	 DjLj7ZlHIXjaCUqDTVt1fKxnYikyWbR38uUhuuW8nUJSNrHpAQmnDSdnJjiEishO5K
	 g/n5UrNZWbop5yRbdysK9YB0hOBI5tfoPC8Nrh8HbL4vGXSvfOMkkWWM3VpIZVNqF1
	 m7cjamwAld2Mb4dSvs5vEjRCODExJtDdCtqn3NisasgAJ+O1NXgb6XINuhxiRQ87jH
	 Xa6laqFXIJQew==
Message-ID: <sashiko-outbox-276222@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/damon/core: add damos_quota_goal tracepoint
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>, sj@kernel.org, akpm@linux-foundation.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org, rostedt@goodmis.org, kunwu.chan@gmail.com, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261217205838.42752-1-ravis.opensrc@gmail.com>
References: <20261217205838.42752-1-ravis.opensrc@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:07:03 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6A99E1C0013
X-Rspam-User:
X-Stat-Signature: 6qu7cweakzhp9fyst5x8dagp3pnnt8d5
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797541625-946797
X-HE-Meta: U2FsdGVkX1/YL7Az588pdvyj8nkWv6soU6xlgtqaGDG6RU7MwCt55NDFRiUVh05nJU6fQddUKo21oM24Pb7KGC03qDTeNEy3i7a2+pgNXG5NBT+s+rC1Ai7yeTZYPz0PvELEuEj7gDpMIjQtPbhyj2KWQhHqAdrZwz1JHHXyu06UiSdDVKiAfEF+bqJh1+YL2Xi/peSlN+B56F2ik4cPyYF4y2MpSxMuJ1M+6QpuT8DAjdnTCSimL97tWy+uq4aYBiSCHHfxA45eUSk9FEhL1IGxtHgD06YlFYJUt92+yOWjuUCNTqYw+cHdzUqew8OvaWC9fsYdCPUBiZPfHL4vbf56eUbNLseHdx7eeeT2+NTezGSLUGv8xpUTCqyB8VL7yVdNl8vmyrlsFG0lybEvwdBXBxLP0xVrc6al1KWinQLkveR+LGjgXWHwer976jMzsc2M82AFhUzj0Ep1OufXeN69hNA0Pv4IqCciJzjgmopuqbQNKHgpY6vlK0GmLvpM0e2Wefh3j8cEFv5bzxvBWaABylasur6AexNWiGxa82/kUh16gcpLx42ajCdM/4KfZR72I87qT+IFxNJlfSqw0Comz961AE4LUqyZblsF9jGS301FQ+L4qzbskhs8HKEo3nVPMmhNxq6AJYh3fDwHoRT/yeiBOjAmL0pxzKbQ9Eg/MGFrLxg07n+tVVQlQZrSEPcWfsNrNmrdLKE3S99iisahXfnDCAfpBGlk0lz9kF8OBA8SbQ/0gpMzkVDfd3bXXrGiF10R0W+EF7V+lFOgYOMziMKsQaeh1C48PEJBeESzk2w+hQUgaO7uc4gG0lhgxser2+hRqBmZqfcSkyVZxj58ffFeWuyPAZ38SO019A0g8CCDttDmlkoQN/xV6SWbPkkpJ8n8y6GoW/AJXxLtZ5IjRJFZ2AwiI55GIlVhZLx/x6Cqa3/rD0YEKdjp3ETS54BNTRum60BAF+4ZSsF
 DROiUP2u
 j9y9E19IVGEDCZ2LrI/uzKpezQUNdHZ/7rKgUulr8pFAMQjLMtGm+IONVnqmCruIHdFhzpElBuX5JQ9RYbwO+Iffolo+Cjq8EkDEE5RPXPD5FkRSEnQLWhmckXh5kRMYlj4nJbhG3+d6EDwJhwic6vP3LlDflAL5S1gn3ZZSrm70U+pKQDAx/Rsf3n2Ex+IhTj9wQ3BduQFnI6oIZUxo9H3e7k3WbJyuy51mu+x5yTfxCH3UUqNBim4W0S6ewKIFTOwf+7hqVcgMjzp+m4kD2/zyH4U8mVBb7La4Z1rt5bvApUYV9dXnISAqA0W8J46SNyoMU+z7HMAI1tFR0jgLZjVTeMqfYBkFWAdgtG2023sXbM0uuxUXWkuPzDPN3TwQmh4wOLcARj9l6FRDyxS+Wddto/pGaC7lvNZsNl5rqT0V2X1abuRXY8ZKzE1ATf1Q49mYx8BBUlm8jT7KPZPZ4Lez0KkFsZDgq1txsrpjR1eZN5YpHANWtRK2uA3o9RcQG/uGuVc9sesyqUdkhpFdcO7Hu0pMik/yqc6RAX/IpEGmI+T3+5WyM8V9CmEpy5x7YYGnNvft858sV4Vb12LOH1PNbZ1hYtghpa+tUXoDGa/S5e7eUQib1GyrJw4uZ6J6Js6cmbUuahH3Ol5n/Ooa0DvmBP+jqd43kZ5ngDjKkGkeAZ2bXKDq5rSzocrpSk43cYgg8W9vWmMkA6VOc2FrmLEUN1U0qL7pFbjsWt+znyGccKFEkVuob2sypTdqk4pKPgHr++AwFoHw/HUbhzzHYOwPM6mf47+jHiCcTkONFmQjgM/4A1SeJV0sTjHlLq+0mD0dKF08eAQoGHzISh+Gh6eQbYrmMnRXE+EzN1Y1pB0ZBw5fSWOvj7nuGB7VpKCqWDrQeIE98waPQJ+M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/damon: damos_quota_goal tracepoint prints raw internal metric
  enum
--

commit 8b5d60701a7520d983d21a1402cf85abe2fde268
Author: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

mm/damon/core: add damos_quota_goal tracepoint

This commit adds the damos_quota_goal tracepoint and emits it from
damos_quota_score() for each quota-goal evaluation.

> diff --git a/include/trace/events/damon.h b/include/trace/events/damon.h
> index 8851727ae1627..19c4b1529ae14 100644
> --- a/include/trace/events/damon.h
> +++ b/include/trace/events/damon.h
> @@ -74,6 +74,43 @@ TRACE_EVENT(damos_esz,
>  			__entry->esz)
>  );
> =20
> +/* Per quota-goal evaluation. */
> +TRACE_EVENT(damos_quota_goal,
[ ... ]
> +	    TP_printk("ctx_idx=3D%u scheme_idx=3D%u goal_idx=3D%u metric=3D%u n=
id=3D%d memcg_id=3D%llu target_value=3D%lu current_value=3D%lu",
> +		      __entry->context_idx, __entry->scheme_idx,
> +		      __entry->goal_idx, __entry->metric, __entry->nid,
> +		      __entry->memcg_id, __entry->target_value,
> +		      __entry->current_value)
> +);

[Severity: Low]
Should metric be formatted symbolically instead of printing the raw
enum damos_quota_goal_metric value?

enum damos_quota_goal_metric is a kernel-private enum with implicit
ordinals, whereas DAMON sysfs (damos_sysfs_qgoal_metric_names[]) exposes
metrics by string name.  Printing raw enum numbers couples user-space
consumers to the internal enum layout if values are ever reordered.

Using TRACE_DEFINE_ENUM() and __print_symbolic() on __entry->metric keeps
the 4-byte ring-buffer field while emitting readable names and exporting
the mapping in tracefs format metadata.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217205838.4275=
2-1-ravis.opensrc@gmail.com?part=3D1

