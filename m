Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 55B61606A68A
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4hioUV0
Received: by kanga.kvack.org (Postfix)
	id 0ACF46B0625; Fri, 18 Dec 2026 07:53:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 08CA66B0626; Fri, 18 Dec 2026 07:53:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EDC406B0626; Fri, 18 Dec 2026 07:53:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C090F6B05D2
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:53:27 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 39351A0740
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:53:27 +0000 (UTC)
X-FDA: 85557094854.02.40C994C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 9063510001B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:53:25 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I4hioUV0;
	spf=pass (imf14.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797598405;
	b=4p+aINDKsUPse8ZPgtUtVkYqxf5EVBeul/nYRshZAWQ2avq1yrjDEzR5zS0rb3MsPCnEFr
	TmTNN1fQzAYdBXbfIxHOkbeGzF/E6e/cSddw7dQG7/2YRjveH+jFZJTpY8aFrSLah3M8LR
	Z6VeSpeYHLOLa920ArECoRnTcFTnmGo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797598405;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gi47R1H47ErYxULOoDmn1aYeOX6agEr35lc9844SQ/g=;
	b=IX0lEm9BzEUper2vZOsUiJvsVvpRgiD1d+u2CYZL4u97VsFoiQndNu8hX0hsi5zCAEjMBg
	Aw/gQMuzzvsdfzphl4MXKovYyG9GYv5DkiU+ivOZK20Elrw5E+Aze2NttJCoCU6sAqSmxl
	97RGikrkrMWEqVdLyoS60JwMszjPSyc=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I4hioUV0;
	spf=pass (imf14.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 73D5162295;
	Fri, 18 Dec 2026 12:53:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D4FC1F000DD;
	Fri, 18 Dec 2026 12:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598404;
	bh=gi47R1H47ErYxULOoDmn1aYeOX6agEr35lc9844SQ/g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I4hioUV0Dpj9JXF9NWjkwVs4lrIGhVhl4lPOmvhUkrCY/gqVM1+tR8PYRDENvByxP
	 oKwOys16qUq2Y+UoeZn8EG1aFyNYOdgMe8OC1xQjwWX9LlISxxa3T0ybR547sQOCML
	 oyrc6cPUaiPLo53RzB6w8kIZDxqudt1iIvvCwvn4IC7M/3Nd10/5fAI6b4+M7SEbHJ
	 555fDLmGUZnS3+rR3rp351LizAd6wzm/ltAtPr5DTMtC/IRTuZCtnQzLM3yIU48Pg7
	 KdWkT1cjYEXtN0Ux/+Dc+5VdIxOedYfKx/pFTpmDuFAjwvrE1UsjpqmW+RKWGpHGY3
	 1RvdYxtYztnlw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH 6.12.y] mm/damon/core: do not update stat for core filter rejecting region
Date: Fri, 18 Dec 2026 07:52:39 -0500
Message-ID: <2026-12-17-1-daily-reply-0021@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216150746.108099-1-sj@kernel.org>
References: <20261216150746.108099-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: yfupdz3764mocg3cq9z5tge9p47dc7em
X-Rspam-User:
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9063510001B
X-Rspamd-Server: rspam01
X-HE-Tag: 1797598405-894837
X-HE-Meta: U2FsdGVkX1+36+2npui2XbceG6huiLlrIppegTmcSIBrHD3i06UTy3RSHcGW/G0D3e0/cl2O9m3uBkYYecWS6SyZAgmZh2fYaP+8jAUensUFQMar+ZlKD2YTPBKvxijOFrm6w+gID4+yoYU8esUh0ZELrbk9pRMAb27RbPfnH8Qe8Hk0oJIu5H4Exokct3cBgVphu2qa/lgR2F4+f0W2Lf2pK9kFdyClx4JfjEVm3mRSmlpjqlJMe2N9wb0my1Qa7pixwsxJ+XtHMgYLNhJhskvrQ9Llcb6zuoai67KjGKbf4pPaSBfS3ow35jZgNDKYi3O+AvlOB2LY4DAdMV6xAxBZQsxNWR9cwGyGbpuaWQv89dNV6PcuN5wSS2fGVevP4IRYA10z42ELAIF/hNEIRgxQafqcTWRjnzH2BjgewWHZtQUQX5e0hQRhRj+tuxPB/zHc8wrTyG7IuV7U5RWNYlj2o9i5jGjGDTgoWcjmkvtx0mFhk2YrnrK1+jI5W8k+2jeKAlqzyh2CzgnHM+MZvTh45k/R+zFbVCGMLDRJcmUWfJPZl7I9G85YCfbX2Dn4Tr8nol5ZIog7QYzX3q5lHOH92p9U9JSCmwPTNg3gNADXDAshavRttagBpmvnMUIEsGX630hWdt9VGHdz+tPm4+lyjSqoy0G/W/Zh1mzjyV7X5v2scOBeVM0lprjyKtH7hAijspjkqZ1z+dlxE8lDlMMW4pAwVoCKJWm+CzsB1V5jWU1idacAyeq7HwYPTV6QqKe+mJd6j62gIa6peK807XCgiwxmtS7BgtHRxSf+weongwdrYmo9w6Cx/mvm6Y/iy0ai9Xely7AvXpjQZDoQKuYZWtPkNxIoBV5EJXC+PSpQ5bWa1bKwaQjiFdnXyKqSwocLZp+GFRG87cZBjmC8VGO2k9LT43k1HZuWUhO43/lRYmI1t+RC1w3QFoj7u2CTiFdZW25jtMT9w/XT1++
 DRUOrhvh
 3A5VSrm9Es3a5xkWtgzn/LGBKYWzK6LG0kZw7uEtVI8okfCvZOm9nViQm12M9lmvDAwLsGgvNdx2+2ny+BvV/ezvaN9y4Go4fc8CL2gOMOsD7SXiK+ADA0ZCR4iovtbmo+JSWCRhvceC9vFamp7jwEiqlmLh0dDsvMgJkl850eeYUsVejocpt4X/x1X5adrbcxB8oygyNwim6R5IGUWfZJ+I/wSKKIJwGHDN4/aVaP9yGiMTqteobVOYSaJWZRS32yFIEKfmnCa3qosMIJo5Hlnvhl9G7aKN9psJAbmQ+zZWkrVODoZO198goEUPJNMuTVuzDw5iTqmumhzzyXpAiMsnQQz0qcxq8KgaAFZ2mwa1qeIwEi5h/9XMl+y8EiJWHSN181LASGGzMoMt1/GOHJNozoxgwMKP44WuK8EZsiWKvgPTU+Js9TS/CRA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [PATCH 6.12.y] mm/damon/core: do not update stat for core filter rejecting region

Queued for 6.12, thanks. I added the upstream commit line; the mail only
carries the cherry-pick line.

-- 
Thanks,
Sasha

