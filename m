Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ABD6F606A68C
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 20:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arOnSQK1
Received: by kanga.kvack.org (Postfix)
	id AC5896B05B0; Wed, 30 Dec 2026 15:45:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A75E66B05B1; Wed, 30 Dec 2026 15:45:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 98BA36B05B2; Wed, 30 Dec 2026 15:45:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 752706B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:45:21 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CB0CA401A4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:45:20 +0000 (UTC)
X-FDA: 85601829600.07.1F6A24D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 30E9810000D
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:45:19 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=arOnSQK1;
	spf=pass (imf14.hostedemail.com: domain of sashal@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798663519;
	b=x5hoCDnKfA0zj28m8l7FMyDvwbvSnWgu18Itrsewql4y+ddbvFQIqvpauWgnBZ09dJqHUF
	zJLb72KTKzmDEJ1clPpFqVxINx7iic38ib4lAdZHkQyziGeFQJzGmv7MsqwNgq5utkh78P
	iiUJRF/Gxeaku4hYdmgkuaTCZw4XLQ8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798663519;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=seR6BE1ybgbATdNDgsxOX70q3PwWd9oeZ2+RIJsjfYs=;
	b=smF9zVV5Z+ABL2d2ZiE6E2f5cyBYcnd+RCCX189/sKjZ5MCFp9YIGXYoqMjdSGMXoncMhk
	gu3LvAI+nIf2qe0V/FZd0jhiBTTWMEuVOlRdzJg5qyQ0Erq/76n0Ggh6Zd0Hl3BujMC/Kk
	KScL63Fkj7az6Uq339XrkS8BWkKMx8M=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=arOnSQK1;
	spf=pass (imf14.hostedemail.com: domain of sashal@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2981441F44;
	Wed, 30 Dec 2026 20:45:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2701D1F008B3;
	Wed, 30 Dec 2026 20:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663518;
	bh=seR6BE1ybgbATdNDgsxOX70q3PwWd9oeZ2+RIJsjfYs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=arOnSQK1tRMzEaBaz6CCsvWArBVuS0+dwANh/j1/gnFeDs7mqNaFKWM4YGzmQw8Py
	 SWwvJjafEhXUZLWeBdpt10DMLZRj49P6BHSYJKpa5Hqo9vxr4A+NkTjqKk6l+dGRKY
	 TNhR0h9+CbHWAJbmAcLrVDdhzat+UdxBCP2CkXVrID/sdQ+gatF1NDivXtNJthIyIW
	 Ibs8HYmE/EihFewxCb7rp0CD4CSI9j6M21RjlGOM2Zzi2so2F0paMceJ1bjzNKZLet
	 NEA5yxiTNRwDdMzwEr3lpmYVlQ5/KgM6VxnZ/ldaPSEki7cGzQ53PyqpHO4AH1cMHu
	 HCC/acBxVeqqw==
From: Sasha Levin <sashal@kernel.org>
To: liu1298662399@gmail.com,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	akpm@linux-foundation.org,
	david@kernel.org,
	tujinjiang@huawei.com
Subject: Re: [PATCH 6.12.y] fs/proc: fix KPF_KSM reported for all anonymous pages
Date: Wed, 30 Dec 2026 15:44:45 -0500
Message-ID: <2026-12-30-1-daily-reply-0013@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <nh-6a77adac-269f-497b-8200-1169bfa299f0@google.com>
References: <nh-6a77adac-269f-497b-8200-1169bfa299f0@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 30E9810000D
X-Rspam-User:
X-Stat-Signature: m5xye1fwkety8gdu9ogtm6jmbrjffuhm
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798663519-95034
X-HE-Meta: U2FsdGVkX18UJY1Mg7tevIU+sMxwtTn/GPfoDd1G5zIVvoCnGaDR42xmQqNrGEnKmxOeGQUztjszrWmbPoIzn2gv6EcNh60DyAKA5Ltbqu60yvOTupsVRrVig8XVEv1FMpH9buu9lxVOSIgaww2OOBmzv3QHkj20JNrzNtTXYWk/rrm+pprYXW2KxVof1D5KIHi+h+cuHjaINrX6L2UBXUR0INry4kqdRUUVG8BdPaDovgTS+knTT1ePCFUcaORa2x1l3EtuZmX3YqUQvCe/vDNPY+K/iKyMyDP9HAugaBELUtbApESg3m4y1N0jgJmnVIrnm/fi16pOWWO810qltBmr5JupgEUlofwaG/Kqze4gZQdj6muuJZ8msjD17WnE6gZ4+V/3lS+Sq9M+uNJz/RjEhC8MtZDm1pOnGUFKFdiN/8tvnDuLpuR8dv24WTUrdgMuDERChQKcW0886kGD2lRWtytPh5pI+uowCXVutWjIXRqYSHvRAXYNntBGXMWNJ28P0MsI7iiho043WiGzXPMI0LISz+pyCv2tGc+pTl2Qw3GkibwkzqRel43Q59HbC0P8deSRZup3LUbrlW+lfUVCaZtc2FUq0SeX/WmGhyFKceAmKi34tUdOr8DaTJ6CWD+fDZigvvsMeyD2CeEvJ9CMRq0fJia+N5Ql7IQT6wBXZsbLKa+vkXgWUqKExSynsH52W88sEJOtQlKxxAjxOqUqFOwzXQjXuH4uJUfpnA+Fx6s449Kk0lmMDudbp6I8ZKHetYsYmVvx+JOuB7AkCsIYazqHd62CkI6uKDPbWCQh0tXUeP9ywOPSbv7iGkHvIbpA44IPo3HJ8CjnzLw5QjB9hz7nXjn5icq3KCX8X8b0lNW7Da4Oo1o3/Ohz/yCVwQyMeimq+Kk5GKMshLUrDEDOAMJ2U6YMsXCcWjasneNCT4b8YGS70eXeuG7i16mhUanraeoBo8DWLINjpoc
 9hTuiDEv
 uQN88dbyZQFjNrQAS14GK0JjTyg/i43G1g7kmT733RbH/LBrDfAjFFYi5a45sxNcCTRBsxSEZ06ye9t3GeV/FvLKGJ5WGKbcoZ88alAdZT9h7st6x5BWjCiu6DDnqXkazhrid7ZM3Ce6J2TxPyy3mo8/jjhadJFHhRleLEqQ+cSg+D1U8bT+Yzi1ANyd2zRCxhPuPbFuViYMCkXmVI4vhjVvLVOBPI/00B5zxkd3md8FGN/TOEm2t/m0OGhDP7mZE3T1NQcJJjc4UIrSRAqa3LaYgcYfZhI1vjn7JiFo2RFHoVDtPa8tYn6267Wp8sDCRIPjQj2HxuR5PZvKkA5OgvTAc66sNKJ72e28vp5Zd6pwVi9NO2Bd63DkYzGo4SNgidctNbu4YVGLwTjgCAx0ALK/4ghSmfsZCvztpts1GSOv+wSEOkR1wFoZmiY3wID3EMN0rQdc066MmzqbmSxGqylZ23LlqBiTsAq1nLBu1byh4/Do=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 12:01:40PM -0500, Jiawen Liu wrote:
> [ Upstream commit 81401cebfc1598306b0a981b5f9ee5b58c1aac52 ]

Queued for 6.12, thanks.

-- 
Thanks,
Sasha

