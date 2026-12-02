Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9299606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 13:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxZfQKnd
Received: by kanga.kvack.org (Postfix)
	id F2FCD6B05FD; Wed,  2 Dec 2026 08:50:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F08236B0632; Wed,  2 Dec 2026 08:50:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DF7DC6B0633; Wed,  2 Dec 2026 08:50:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BFD506B05FD
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:50:49 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 5926DA7CBA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:50:49 +0000 (UTC)
X-FDA: 85499178618.25.FAFB318
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id ACE8F40010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:50:47 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cxZfQKnd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796219447;
	b=CpPUuuq7gYy9u3uwlKhvf9nKSxnjMwWoRUl1kxHjqYrs/9IdRLcjXhv4/6rnWgasjyPkVN
	1jS0O9Fe9tqsXZS7ZmcPzuPV3uENKJIfYulzBTiuw72QvR/lg4T7DVXi3yiVdzx/VLHW9v
	m4pzC0iQZhsugEtbGyZJIVhpM5fWfkE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796219447;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wS0ARO4sjTTk3vApP12CD0WagxvdHem+mch6+Q05Zpw=;
	b=S+f5I7pR2ORDAbXRdZptjM9eVu4pZZbRcnCPI8IyghAzwArZJmTgjXu6xnAM3hYrqEvRgr
	s0Cithd1Ag0wQcgc0IeT2iVKyvLRpmMxr0vsd2icVqD/cm56JykrAICw7FXV2KpfPbaWxO
	NhrP08EFNCajLP4rTmFJtCPd2DKbmhA=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cxZfQKnd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 07146406B4;
	Wed,  2 Dec 2026 13:50:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 292921F000C1;
	Wed,  2 Dec 2026 13:50:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219446;
	bh=wS0ARO4sjTTk3vApP12CD0WagxvdHem+mch6+Q05Zpw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cxZfQKndvcDrNAdbYJ6WO4Vhccv1+lk+qHsscrZDfGs5RR/K+pldq3wbc2/keqA0+
	 eNJcHUB6YqMU2UB6EwpXr55CGTkWKNBH0OLjSBUQ5I0A+6U6ih9tBGQCdYoJThx1PP
	 XOS/re2IDbf8k+0rPN32jvmdEiHcBJynq4Tp/Xri7Ojs9B0YoO2cQV0XsauVpJCCgl
	 Nnx1Xr5BzDdRnF7UXngW4SSFRK0sERuh9QRSh2KwwdeqgmfgWf2EzMDBmA8SoongV1
	 d70l4dv3IhrSE08E1JLmWsJ0Rn5fToSXzg8V4D7KQgW3gLcs634SkrqXDWesZxFrPg
	 17i2JP+gjXxZw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: David Hildenbrand <david@kernel.org>,
	linux-kernel@vger.kernel.org,
	Barry Song <baohua@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Baoquan He <baoquan.he@linux.dev>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Youngjun Park <youngjun.park@lge.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>
Subject: Re: [PATCH v2] mm: free the swap slot of a dirty swapin folio
Date: Wed,  2 Dec 2026 14:50:36 +0100
Message-ID: <179621942315.5069.3046736261127187699.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127142357.1112193-1-alex@ghiti.fr>
References: <20261127142357.1112193-1-alex@ghiti.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Stat-Signature: rbftrftmzazpe9fuh86gh7pf63ia4djb
X-Rspamd-Queue-Id: ACE8F40010
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796219447-325949
X-HE-Meta: U2FsdGVkX19WTI9vJxoUfu7oybGA+g+ZwH4qsJt2w8zx8QswdhfukIBG/PnDRTeDf6tP36lfDRIU9kaKuwtiv3vH9cvX5rdTeRIROrCydSoxNjsrAizYrjBPBOuoz5hhFV1U3vkQ7JI3uiNzhiVJuZFd9upGIVL8k4TyAUfpp0hbAM8/Y1jRisczaeKIl6hr925R5E875RHXM+9Eae20FMXk4ShyzVU+CMsEcfTg/XhNuc8pYyB9IsEOkN26WKblA9Ft2lccCWWXawtMTrXrYOTPBot++qdb8UIus2P5wymZ4nQbY/d9vB5chtfhF/qiayo5dqDQxWLx8/nurPXIZuBTijdByycjbhw6IQyXxXjsFYj3rjHIXg6iWYRrPiACt/Tt+BkCAG+ihijVMs6+o6cVvCoq0vTxFhXXdIbsuC3yGlTxK+2cf6T6S18iojqgEDJ68TXuGb05eLaamhZLnuIEiK/VWu6CAdg5V2uN1gbYbxPmXCQAreT99oaeAMsDJKDsFPiOHPdEXrqN56wGtqYjToqqBuCILnRyVUO+GcpVPq+iZRy3fDH3J1SexbY2tSCYVSqCO8ma2fXD0rPDWvb1WNV6MyAbmJWteVowrXrb0NHUz1Qkw8gSgA0Nh4bhaOWCui4ehgoY2o8fxqSSjul+yjkrcoc6a7KVITzxicXYw8o+zuHX19b7osDLp4xngWmVMKirwn4pF4gic3Ni2glVHIi3QuFqGayp7IErb8qWuCvKfFXome67dVMEx0m0epkMVg4WaTPbWo52h8lLBEnWk1a66IrmtZDYOJKsywFkOS26ZltsuR4OH8VHyVxizxtX+DNOrLKaDkN2zzqlNS9UXm7YUbNDAOcA9BQ3IIAX9UAtI49KZm2mlWJhcLwcHFej/KKbisoSMCAtffYGE79IDEuT1XKnG0NNTi0ogC/ydpSGEF/fX7pgfilmVtD9UYV6V+n65kX/mHQiNXF
 XOhqqVOc
 B6/iqonBdETQ+JIh+qLUChgGYKb5PIhlIsIE5qIRkh4oJPkvwJ69u+Sug9VSx43juc3OixzHdGWF2r86MBt0BAffjlRalu9L8jUASRfsul75PTvY0ZhZAVA/HLepSbb/ugAwzFmJguihdH00fpWTIUE98GoE1L5KIENtzX677M1jPfUxDW7zwCOgO9O7ku9wMLdFyGsRowBqupU+Y26VPQ054QOPZqVVVxCf4yhBd77yibIhG35oNv5B9TAPnYTMyM1Jd++AowmSvAHlXgVxed6ApyBgyFp4nr3lmkYUWfrJNzIsK9vMiNtnGcG1nn6DaRyALOtxrCHYws8YB5eysuNIk+EZoT41qaqFCgOum444i7yfWh7QtzipzDf6Yptdwl86GE3Dhh5fpUs69AyQ+uxywD5MHmEIRPNMRhgFu50u+FzIicIcYGVQwXkAALcXPL3s8qfPAFs2I0Oj41LYozWqNvg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 15:23:27 +0100, Alexandre Ghiti wrote:
> do_swap_page() frees the swap cache of an exclusive folio on a write
> fault only. But when the folio is already dirty, the copy in its swap
> slot is stale: the slot only reserves swap space until the folio is
> reclaimed again or its owner exits, and the folio has to be written out
> again anyway.
> 
> The common case is zswap: zswap_load() drops its compressed copy and
> dirties the folio, so every zswap read fault leaves such a folio behind.
> Without zswap, it only happens when reclaim bailed out after adding the
> folio to the swap cache but before writing it out, or when the swap
> write failed.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: core-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm: free the swap slot of a dirty swapin folio
      https://git.kernel.org/mm/core/c/b309c401

-- 
Cheers,

David

