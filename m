Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD544606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiySYZt+
Received: by kanga.kvack.org (Postfix)
	id A79F06B05C7; Sat, 19 Dec 2026 08:01:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A02976B05C8; Sat, 19 Dec 2026 08:01:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F1996B05C9; Sat, 19 Dec 2026 08:01:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 69A556B05C7
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:01:50 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E26E51C475A
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:01:49 +0000 (UTC)
X-FDA: 85560744738.27.9BDE9F3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 0B303A001D
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:01:47 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XiySYZt+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685308;
	b=pXR9zWqGlOgUA4AlXU/hg1ze9x/attUUh0BVpacuVnnH4/MTobePL63puoHWNmJwhC9A99
	szAO3Z1KVzViNgPuqY1hnZuuk/G1gsaeEDIjsq+VsRr+F90LqN71YRBD4Y3Yraa192H7C4
	9Xgshd2otQmeYqwLJwH+gbDKR/i0HXg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685308;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WqArkTFmcF6qYfWd9CZRVEXQf1qMpEAEY8+OykxLsvA=;
	b=4KbHzt/V+kGryRMAGbEVWVwcd3io6imaRWNjk5D2KKSb6S0M3yMcWe7He4AUfS4bOoPe9/
	BMddw7W/TyzmqOYdn8EpwKy+Q1/HCWZgdbEgv7CVluiLYvym/ocXmymmVuTh3tJe0mg93a
	soa8cSEAQX7KrDfDkxf0z9LS/Ki6Kh0=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XiySYZt+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EA0924386D;
	Sat, 19 Dec 2026 13:01:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84E251F000D9;
	Sat, 19 Dec 2026 13:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685306;
	bh=WqArkTFmcF6qYfWd9CZRVEXQf1qMpEAEY8+OykxLsvA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XiySYZt+K/Wxyo6z8vNUQwKwEvX2OncxGCj4fEL4XN+nOAKC53bgZFICK6jjR2X4Q
	 86Ce9WuS1KoxsorLDE9zbCshGumdO93QoSWdd5mhnf3D3zkyxbrhLaoVIvo4vzoTiL
	 KWcxAlAARJd9S1t+TMg1tChlLAj3FVWm/HxqCVAN3dfINvUw+Sb2XH29tHrKqolEDx
	 HyC2c/gG5qIsVWD0ErBkdo01Y/mzYOE5F0/gpx6OFL6UiiL88xhnTQSJPVCCvYzAuD
	 +0PlGxJ9b182mBOF4Z36egXDQrlbTKkLM02thNGgkiCpDzXj6FU0ziVwPUtgJco37d
	 ipIRd0SHtTjeA==
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>,
	"Linus Torvalds" <torvalds@linux-foundation.org>,
	"Jeff Layton" <jlayton@kernel.org>,
	"Chris Mason" <mason@kernel.org>,
	"Josef Bacik" <josef@toxicpanda.com>,
	"David Hildenbrand" <david@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	"Alexander Viro" <viro@zeniv.linux.org.uk>,
	"Jan Kara" <jack@suse.cz>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	"Jens Axboe" <axboe@kernel.dk>,
	"Heiko Carstens" <hca@linux.ibm.com>,
	"Vasily Gorbik" <gor@linux.ibm.com>,
	"Alexander Gordeev" <agordeev@linux.ibm.com>,
	"Christian Borntraeger" <borntraeger@linux.ibm.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	"Eugenio Perez" <eperezma@redhat.com>
Subject: Re: [PATCH RFC 13/83] pipe: don't request a full page when less is left to copy
Date: Sat, 19 Dec 2026 14:01:36 +0100
Message-ID: <20261219-eulen-manisch-gedehnt-19b1f375910b@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278531@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-13-363587629cf2@kernel.org> <sashiko-outbox-278531@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=331; i=brauner@kernel.org; h=from:subject:message-id; bh=WqArkTFmcF6qYfWd9CZRVEXQf1qMpEAEY8+OykxLsvA=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoAx85n42Yd/1dsFKGlIKdeClDnTM5GtJLjUq rFsruyQVzCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaAMQAKCRCOsFbVPuyx LZtQEADHcK/fIBkGP3Rr+nNZbJQWJPRSxFDyr8shM/RRg0mNEFaesu7LyxFxCIta87Zk4XtqKHp z2CeLI9x3ZDgpR7b0GKgLaGJvrrZZA2BmXNnBuZiUHFti+qI88McGbKGCS6RuEwivBCtYQkQAAH 0FmKKN/bIjukBShCmGhRg/VbczKeijmeX6A70HIO+lWTXk8cSQfI3RSV7eWzvicPKPhkITKgeun lnAZs82Ovx0zu1oNu5sObmHz/5tgI2i7XT57WVX9yfw2BtVejqcwJXN2m7nB5UscCwxy11z8fVR uEDVytGUuf43zzZsTZENxNv7hWRrHmP1o8XTpXOvdBmxvUK35BG7ykMn3s5YOzpzc1T7BeeLIm2 MGtbJMxuSoHLjMCQ8oibWVZMnyF5w4HKc3zdn8Aq9DL6MYxon8jaOJDlDuxfnzBJQ3eBXpD+Trw ErygNx8YGd7lze65ZLKNNxOQO8mSgoZYP35TQsb0PtYLCYOtZxm6hzr7dG1rQmUsp1J/tCQP2Xl of2JzKK3aogJOqB8UXvloGgkE63MsHyZ0SV0PTZU1oXgYumsEMWj9Dsf+M2kn0lsiCQSt9bWuBx FfRxATr4jzudlzIOk9tLCLedqjgm+kxye2iCHn0yKL7vPoZWsMl+aGtRBq0fWsoCe0wAy91y/n7 KxT
 92Y34Eua
 wh+w==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 4s1g7weon5zinac1jytoxkgr4aas7zo9
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0B303A001D
X-HE-Tag: 1797685307-949654
X-HE-Meta: U2FsdGVkX1/5vtgyHp2MGnTCW0MtCG21nlt2FtLPdAOq/yyEF3BFTlOmynTM0kn09XVHHWcD/uYHYDKIXBo3x0hmRr06komVdM/EpWwMXhxF3ttfJ/AffdSjpeJNHMYtA2TKPHIjBptYjjzuz+Sh/NPzkV1f6tbrr8DNUSgiZXCexeEkB14FG1tjqS7ntaCpuIQQPaCb4rjx2M3lemj4b03lIo1a5kXmEfjKNWh7P/sfBRvthQE+TEBUEjYFLMMTHIguOSh5LNHbbN1/ZWslknodBjey3wOdTXoFnndJVayOxf26rnGXB8cpx2/d1eX0wmgs35Pe7YImXbdALs1WfayMSElvNcJqnWT8tH9HBkKJUADUnVUiNrJ81IyqOF2/eL3UpcqJ6CZbI4Gbd5pCEwlTdrBHz+oKgJU09rNDUlb0I/uvkoutazhDkuUEhzfzD3np0hF6j28AiTeROJOT2aIL0ZpH84cp18xS1CqSLRBoDBxhB/ABVZtOyIIEK5cjTrWiJkLE+k+jvDK1/EwJx01kTJ8l7owDakcp/QOXZc2oWmuuywQ7wbe6+hYMVg4ZWnjlkzPPWJgoRLq1kGVuV1/B87PCvKGHtb5aZ7Zj+ZnmWJ+DOx4zw6rj4ef1GuGEqjaZgyezjS0EBko26CeVvezeTNfbhtfa8DDvJSWd1rALP4h6F+8WuE53EoFVy7Bwgorih1WSGvP9vZ3xLpu2tgGxssBMr43u4hxCgGCWamnX+9eIQBHbxVkGv9ib9vnfMwUpElZLdkV5B1rXkf5chk0X1wzmA84jxmicf3/4prpv/xRUgl+diKbZszWYHdYPL6pp1LnX00ZF0oEPdvE9UiA8ysOmapUsqlRNqQsxaCch6oHPxb3UjTmPWJP5lM73BJgPiAppgwF50xICjgVTK901OlLiPzwjwFhx5Z0Kv69Ox8JKSHJ7y/qMd7gRH5V6BOLlby5sRSORq42kJid
 bF8m5yrG
 loVDnVhdwW3feViIUG+wmzmX+04QFxQjWMNo/DM4uC8/aejyKDnv7Y+Z2q3Rgh27cUJ/Qo9PbYkHtO/H/xUoRuuya67NEq2D72bvQTNob7YtKzmNIdIxXANUsVHR3UQGAdwiB3fH3apXFj+YrWBgcne39T7IuMirx2pC8FO6IRhUm34Lh6S9Cgpvd20GWflrO4ewv8qwdIxpLGh9axjQHkKHNL3LGI/LgD0J3Qkeky+EaBjAHV9f50XufdE2x3s8iLrxoRaW/xxuUGWLFL+4IR5ny+2Szbki238Ut5u4OhQzEcdUUqqaimwh1nT+zhn/Ut2p5gGUbuGk29yP4aoGMj6TGsLrOqupIfen4hyNcRXt+Tq3wJAlpcCiSsucgBtIPx1bW/ydjY4X7r1m4Ui6EreOOW6d74FG+mPgDlAcQCKiqdoS51sDg+BFcGkbPYUtjEb3phKOME3KjeJEBDBiZxdYD8LdFXoVAIchUcZlynm8b3Gdqda2BC0bsbSKuyTWA/AjJs2qapsGXe2JUMHdvpnWezMYsN2DzA6zF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:35:09PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should this redundant loop iteration be fixed in copy_page_from_iter()
> instead of working around it in anon_pipe_write()?

Changing copy_page_from_iter() for every caller is a separate thing.
This patch only cares about the pipe.

