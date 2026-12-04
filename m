Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A91D606A332
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 19:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KgG3gpUH
Received: by kanga.kvack.org (Postfix)
	id 8FE816B00EF; Fri,  4 Dec 2026 14:50:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D6C86B05B1; Fri,  4 Dec 2026 14:50:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7ED806B05B4; Fri,  4 Dec 2026 14:50:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5B63F6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:50:03 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 67469404FE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:50:02 +0000 (UTC)
X-FDA: 85507341444.01.A668CE4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id A77A4140009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:50:00 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KgG3gpUH;
	spf=pass (imf23.hostedemail.com: domain of sashal@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796413800;
	b=1zSBmhZNcyRon4U5bMSBmY+od7CjbS39Xe5CLnnHHyIcS7ZKl7zyUd15ETnh9w8J7XuhD5
	/9xTz1aNrCkOib/wPwiu7t6rQJmvuyOI/lVoEaJ4TLxdhk50M1boVuhBZAyRPELorC3eo/
	BEhjWCdeW7HlbHV5suIBHDBmuXgPiDo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796413800;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QFkdA9u6+RSeAhBE18AWE0I9uNv1ZHDQqULm6ytwsCU=;
	b=nzgsTrN/P8TabzLEV6it9FE2HeYgdaBzyqiDEIieOTc89GkASNmT3Djy08UzCNq8H56dbk
	2iFO0UhMni3M4EGQ3kkRMIW0dwMiVC+UeUijiofs6updqBcumvsRfetmUAHQzLi0TQNYu9
	luPnihodT695xkcKoGq9Vq5ZbpaV81c=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KgG3gpUH;
	spf=pass (imf23.hostedemail.com: domain of sashal@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0829145D90;
	Fri,  4 Dec 2026 19:49:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7436E1F00A06;
	Fri,  4 Dec 2026 19:49:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413798;
	bh=QFkdA9u6+RSeAhBE18AWE0I9uNv1ZHDQqULm6ytwsCU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KgG3gpUH3cmeUSdQTkJjBLpgxCyWAaJc66pn3hgNYzVBIqw6bIOt3j0K5wBrNQHoQ
	 kgtKyVgit8/JDZCgVt3VFOjZEKsqvhQjJKcj+aDzf08n6tfExi7t4AgJEAirUtEUzj
	 EW5WTtixb6ghND1xfiXLAlkMiKilHkrSRX8DLsi41MldJRiij2FlA/892hP/BfAKjX
	 rYANHOdhz92WWvIfHK8uldFOpBZeN6TMRwISO0aQhBiJBQtTx63KkB6pyHmEndhVzN
	 9EUOFzUE0s7/efgZZmZU9buGVvArj3x/Doja3Fbb+U8Z4GClfsbNGrEAvtO9H64ndL
	 7Shi+jO700V6w==
From: Sasha Levin <sashal@kernel.org>
To: Muchun Song <muchun.song@linux.dev>
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	regressions@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Kiryl Shutsemau <kas@kernel.org>,
	Muchun Song <songmuchun@bytedance.com>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	Jason Baron <jbaron@akamai.com>
Subject: Re: [REGRESSION] 6.18.y: HugeTLB vmemmap restore leaves stale struct pages since v6.18.51
Date: Fri,  4 Dec 2026 14:49:41 -0500
Message-ID: <2026-12-04-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <9F38E45B-A549-43CE-9A17-092603573F87@linux.dev>
References: <9F38E45B-A549-43CE-9A17-092603573F87@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: A77A4140009
X-Rspam-User:
X-Stat-Signature: ype9qfjchswrz3cnnxium66ngx1dsa7n
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796413800-935342
X-HE-Meta: U2FsdGVkX1+DqAVL+cEDNqfdfvKmdTYIJTAhPlIMJ138Z2Vya8xogp87BbSFvGuNVw1MnAMUxNNdsgl6VtlAIdxb0pMxE7FO+FIZuZqXF1aws7t+BHSDtKR+Jiea2BQh5E2PzGnSHuBFB6fPZUJM8uTIBEFc2d7fun3IGXBXHS+OOMhW1Oe0aHrMzL7yny9rrN/foRtpsL4iRPqy2Ebu+QbvGYi5egE8KKF1VNBQAg5pLBG9Ird1qADEjxtfFtYVLBnZFsaNfFSM329iWFMbHQZO00l8BFnzFWMLyJhtvQ9ybxDslxKY70oqzf0g5J5ENi0wnJ8FdsoEWAEir11XDLi1MHctl/vhpjvpNNN4hGBJvWY41Tq4cFiyLVqG1vZUZo5qh2ZiGyXOqJApivRm17J+yY/QBnrmIeKJc3Waa6ApRq/vf2brYFcxE6K5DHaIbAibmV6h96SQr11GGrjCCV1WwvM/C840n5nmKzEqW3e3R5/M01xxMEL3tAlCPvAnZ8Uvx+cyH0DzhDDGy8Hkj+yBsBsJYWDMslKcIzBFJcK7nEk127X+ix/0frRc56ycZguITxe5DIePIGJmW8juVbDOzGDYvphJeMSM9yi9XQZ2NVCXGd1tdHMh09V7yGyH1bi6dR6GOlo5PWC+tu5nzwwx1cPpHVIqcdlp/gDomBZMdGz9maOEYsy084bnOX8MGbZqUpF99NDUjSuZYNeQCj+lwaLBaDbor87vYumv7lQyWcQel8u+U8Xg1plm8pgdLGY41WxweRnFk2WLgeRAgMX5hU+ef8gls51XRPJvzNGfmpr3iEkYw0mrhGKEPOUuTBPYEK7sda29T1I/AEc+zMaP2c13zXcqIRu5gSxWfdtkfSSMti5pSojg+XZSootfNvvNBvl87SCwgwhM4/sjexWrlkDXUkYsygkKOjL8LS63Ce4z0WDmT6Q4mXQ3Js4hDHYUSmsNqUuRb6hzaAM
 ttHc7kZb
 0VhMAU8dAXS0kuTKrQTPVOk9nPova4gm07+8KYKQt9i8IGM+XPp4vjvRH1kKdScCeZi3p29s1dfDpiwSJGjYMAGHZ4odtyliFmVrYIVF2cfmhMRnOH44a5jGxn4NJacpwFOVF0zV0Ra0Z2kLP24gp9rq8fYM+uqbuyro1jE7EO3TtwXyyf/V76Oaolw0x10fLCcQHvvNdvryI+Lc+kkU2X0MetCfSX+IrqpvQppxE8VwTkyrs8698AJMl2VfP5fjYATCMkZmNvQcCIBaQBF4meQ5z8BOQ7gH6uUoOXs5zgFYZlNo409CHusnp8GkzIvKxaKzmhdk9B3MWclT2a2gVicFaHXItwGhtwCPpFHyArXdAO+fMTBivBWPJakZQGbhdCRQSUWlWsFgS2XbWvK/ndPUyfY/QwHrKTLoAVfsaiDdNBq90NB2Ab4yhQw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Therefore, we do not need c0b495b91a47 or its fix, c7bde43f6daf ("mm/hugetlb_vmemmap:
> fix incorrect vmemmap restore in rollback"). Commit b1b7c045e808 does not need any
> additional adaptation after the reverts. Thus, all we need to do is revert the
> latter two commits.

Queued the reverts for 6.18 and 6.12, thanks.

-- 
Thanks,
Sasha

