Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F02D606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 18:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jAI+cOmP
Received: by kanga.kvack.org (Postfix)
	id CFEF86B05B3; Sat, 28 Nov 2026 13:55:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CAFBF6B05B4; Sat, 28 Nov 2026 13:55:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B9E896B05B5; Sat, 28 Nov 2026 13:55:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8C6906B05B3
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:55:12 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E9C881406AE
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:55:11 +0000 (UTC)
X-FDA: 85485430422.03.BFF1B2B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 5BB2B140006
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:55:10 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jAI+cOmP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795892110;
	b=AQ/wzPUHqsQNGwYsaCh+UsmUBlVV0xd/gXCt5q6rFCNCL5hSFRbkMZ7rnTXLozj6MP2gz3
	iVCVuzW5fJRFIlYcDiLOD2bFmjd9Ttr2ufbqLdggWkMxQbXJDAveJOytR8P1jlZQ4rmeP5
	q5VD4vM05YZvYkXjLB0C6HL1dP0oP28=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795892110;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x3Hjz9mEIVSyKXl1WCX4n2u3w7wq8qym2uID9jE8P7c=;
	b=65uh+P9ckS3NQk/WGuL2HaZvy/wqoFU2DvBBPsWmRbY3MQ4DCFWc9viXFVlBLNQ8FHX9pk
	DhZcEc8rv2LWvYbwnvIV8CwZqjfZZxDnYchy86AZ2mAAfXXTP/zOa7NkR4M+H4JZbt/Kr5
	Nl1AozLKS9DjeUGKbQ8kADM4MC1oAhc=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jAI+cOmP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D125F41AA1;
	Sat, 28 Nov 2026 18:55:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 858C61F00893;
	Sat, 28 Nov 2026 18:55:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795892108;
	bh=x3Hjz9mEIVSyKXl1WCX4n2u3w7wq8qym2uID9jE8P7c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jAI+cOmP1iAKcX8P298CiYFS4ZqU9j6VL5tzC7zqwpGR90Y2GmKuyO7+8GmV30NuX
	 lGI7tgG0B6ETBz5CxqTqDYsWt/CPnMdgj4xkRkQvlj1tP34EXLG4uM/ann+s9MqW0m
	 X4hiA0/Q2Oi/0lhooQDwQ/k7lr7OP3vRrYYa1NqFXrxzVzRruBFGWD32mTC4iYKGuo
	 uivkiAibLYd0CyMAb4oBo6yk42N5f6rRs+3sRpRuM4XMytcbZci/W4k0lgnJLOE7CO
	 HeDrziCwtWCOJWQ+w1fJxltO5oQAXC9K3fSA61gNBiHeJATiHfdJBLX+Naaz7WKr1P
	 H2YJ1sjCKOYoQ==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Lin Ruifeng <linruifeng4@huawei.com>
Subject: Re: [PATCH] mm/damon/core: let kdamond freezable
Date: Sat, 28 Nov 2026 10:55:01 -0800
Message-ID: <20261128185501.163398-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128105138.568d35b02dbc712d486a6676@linux-foundation.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: mw6tzc5z6wptjc7c8t66tb1xxqqoeyqz
X-Rspamd-Queue-Id: 5BB2B140006
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795892110-154786
X-HE-Meta: U2FsdGVkX19BYRBk8mD7Da1DZkKZ7/vo00FVRxfLxfzz/J2m95i60CxPfKJf2mValUIt0vSGnLq2ASpMgtZT0jVKcn6wInGkRmh7Ga9Lx3JGtWfJLrM0ky+Bms4G4bMSEYr2WsrJ7Inx6nVVhDpzGt5XnL1+QlRxIMaA907lUugd2QZI9j3YGUkJvWmfJ2HREKh0D38R3d/LjmF7IA9XTZQ0pKxkMQLvVnUhFpHrUi8wQX9dsy7zUiDaXEsqFfZex09tV8HCrOaLrLzmvpkNRmrTX5Acrx/6goFe7mDhjEwJV1cu/Pjq3tzeHmXYCrlOO2hUUDSyaB+GpCaFuW9r+K0AzgPpUHY1nkhAsOByyCsnOMUVFjv3uzOwLhLNabnfLAMVgC2BSpW/ZVott6oM7wtnhX/TVBMObM3Ala0zze3TADh9cMqxW3I6HH5ND1fTcfA9TJ5wtrRzTBGAOdmCd83TwH0ta8ZjCv/P7+TvvFD9cA101I6g9SfQIszK13cr8nXKXyug9V2gq6HUqE/nYeDBD34mQQ6phnngdfKsj5rAMnzkJyb1jumyUqKeBuNWxMR26Q+gJW4afgEOdZsRpiEjXuuJhLBXa69MCXRejwMNTdmEgoed9exT5eH0vREF6ZAGtg2AVWGakFMjRitCJmYPPwUOd85TFXSvSd/ILlrbFTO+Hx3nSc62Uj9T264hq2ir7RfcOLhq3cBZHuEzr7QSarNvSQoH8cQMxo7r07/h6QN739sobr0X76b91EPHoPJWIGeSPKfaLpMJ0nwhETKo+oZgfT17dcvoV49cuXySuVosrUH4nql57Vmkz/R9kKz4ejHqVtaCnZk6y47AGixlsOxfZ3+P2dqQrJAM8DL+HOP7KJHWBeQM/7qRq3W/+/iprzF07hFMm5wmNc5ROZZhx+8Vj+2y8S9DKpOUbnZfwnhXpAqx6VPM5sU+SlOty/GrRR3jjSOucnA1PzF
 cATrfrsl
 JCoG7W8ssyA+JDnGZrabCmP3IwSFjqzieE4Rsq5oXtmVg7wds6AQQE+V5bDSf/UkTZrWfdG+cm4NfAkvU2t71hZhmmiHakr7G3aUEm40ehxSsh6tCweap2EOzYnnEPLKq9dJjNnIpy3T5veHWdFmaJ4RwTnhd5+zZLXQbg1jRKalyXFcmZkZA4sspO182Y8RzfKeby3TFI3vvhOUqAu/NYrsyCB0OnEpYR/wbkoaHo1jeQcPjTpLcu8S7JIvFFOiM89GQoGlEp7Jslxtk7xXMroQzPdTmb/Qedpn36JliPw+kwexJhYHGd5IS3ldhY//eajHmwmW2OR6u7gtH1fsb088B1fhOtWKiU+VcqMr6sszIIzK5QQHJNDrTzHGxJgCVhekfFF+4mZFSIgQxfT4pWFM0y2JtFfcJ2aZWwM1U+Nm3x4HuzwB++ZbVibuIkFqOSfGvadVVsarUNjG4gBv5Vd45DeQG3Y/S/fbG2XmnSpabupq2OUifjENHZDWP7ZHnIjG+nqejplOIqkc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 10:51:38 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:

> On Sat, 28 Nov 2026 10:43:10 -0800 SJ Park <sj@kernel.org> wrote:
> 
> > Subject: [PATCH] mm/damon/core: let kdamond freezable
> 
> Let's use "make kdamond freezable".

Sounds good, thank you Andrew!


Thanks,
SJ

[...]

