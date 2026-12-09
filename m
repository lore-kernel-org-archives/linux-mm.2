Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1C53606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqsDnq7M
Received: by kanga.kvack.org (Postfix)
	id 5356B6B05B0; Wed,  9 Dec 2026 09:26:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4BEC66B05B1; Wed,  9 Dec 2026 09:26:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3AEE26B05B6; Wed,  9 Dec 2026 09:26:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1C6996B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:26:51 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A51BCA03FE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:26:50 +0000 (UTC)
X-FDA: 85524670980.08.7A7FAEA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 2245AA001F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:26:48 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KqsDnq7M;
	spf=pass (imf15.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796826409;
	b=rExXazLv2XjeLU290uqZD1QjU8R/Oih8KyIVGB+WrCrWiL5MKPFZEElj/wEFxiSW/qOhci
	VR24PvYdlqJdsy0HDIrd/npDgcLjVf5+RSA6eqgWKv+d4jIeNQRuxmZC4DPblKZsDx5BOM
	1KVd8jhpaxBxPQOr1KY3Q9lNWdoOR8k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796826409;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=fYVsBfA/yExKOrXU1aq4+hQYdFwBuJuMgwSCPaJw3Ik=;
	b=Sj6o8JBghuE839vEyp4Yj/Esnz/i48tjJ1y428xrmShVLLEJ6vG9Uv95LQYkVjNc5J4c1m
	fIH3mexNI5OGvWB2EK3sPZZHIiv4wZ29oobV5ItCANPzlgZ/kZJPJFUNiExY5ZN6amK57q
	QY9BwTS8X0P4tiVUuz+71+C4MjhR/Ig=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KqsDnq7M;
	spf=pass (imf15.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1844B4483E;
	Wed,  9 Dec 2026 14:26:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C09CD1F00A06;
	Wed,  9 Dec 2026 14:26:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826408;
	bh=fYVsBfA/yExKOrXU1aq4+hQYdFwBuJuMgwSCPaJw3Ik=;
	h=From:To:Cc:Subject:Date;
	b=KqsDnq7M2RcTekSztkwGJhoRdGV73J3Fxcs9jU9Yp6D5kV1aZDCwKyNlHJe0yawNR
	 yHF4+jck6gCMJ2spATNJP+D6WpXde7ejhPJtVsVrvX8IC77CHSDsll1kCsnY4bk+rG
	 EpN+0fqxs1OFojMH5wk1HtaXlwYK7DCWGwT3P+Jp949Xk0B9KA8hpfngtxofC5qWig
	 K/oqm434UxY6QKuFNqTMfEPrcqhviCUOnOo1lBhWvrL3+3AmrqoTMWFkeIKkM8yoT6
	 LE6p3hYKhmTbD4I02rGYrkvMfAkc4Gc/6Sq9CNFuAaKBEQUHhK+zk2j1fI3ehCbUoY
	 rMYL/548D99QA==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH mm-hotfixes-unstable 0/2] mm/damon: fix infinite folio walk loops from PHYS_PFN() info loss
Date: Wed,  9 Dec 2026 06:26:36 -0800
Message-ID: <20261209142639.87202-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 9ow3mrfg73pu8n7s1r3m5sk5rfwmrpqi
X-Rspam-User:
X-Rspamd-Queue-Id: 2245AA001F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796826408-639343
X-HE-Meta: U2FsdGVkX1+dtmNLQnhS2JdMHN4sD7RzUGrsm9NTm+OokQVDGUGdzvW0aC01v5YJv7k2D2iJxyv4aX4kC/N+5DKrPL8HmyFIDJ7QNqizAwV0kOxCCkSm0FwdrVbdAuPs73aTSpNFQMk7cuxMrylq+8WIbvugnxHbAW6PLdUMferWraMTsSQk19m7aP8wKLkSP0h0qlcZzZXvdzCgF4cFi4xYyviQk1g0wuuJQyM0NqiHVDFN9ZTyzqKTOgleRXP7Q/VcO9Y07SHgTQnt6CJwg1KoCopFTFs3X9XKHUJZYEmsQPRZ60spIjp+WVL1cji4h9SqOu/suD/JQQlYqfqli8mfCjX2LckJMwiPnjga+/x4S3yDazUPiInZx28wR+n3eFNdDsmtARVwT7Zy6DRmw27LpW6qm4Y/8lSqXUjm64zoGHHckz1kP8DigsJiON7Ud5LprLuvqlK46fbOlCWrEeH4pdF1fBZ16L4DzrWghlmEsypTKkKJ/HWhcoXeBLMrOc3DhqSTjoxJMndiFuj/bFQWt/IIUJ9HxiM1hG87g9M1hk00oHd6VeL+OpGRhOeGlVizygapdgdsdd9ttXgQbuBssmkoXR8K5JaCkQoJ7lv6cvt7gFTuVTSXfaMQQfbV4yEuJHpQpwvFRdAW0LIl09IlVMTJuRRRkkYtzcnqZMX90P+vGW4TjnX5ND1EncAtcjmAqOo86VheBpND/KvmZvPk4U6Q2jm6LeGYuySltIppCtwO90N/8ICC7Q6vxWwSlMpQq9aKqQNnOe05rX4IBo3IBzcJOIPg8k8dtisd3ksAVm7Bdm2ALmZ8SxGFeCL9skHDA8fBMtGHUIaZSY+Db4r4Dywuwln1nPiB8V7XmQvfCGW8QRvSHhgh0sL8eDMhC6h9XnhdQLjsXA2xKdOx0xStQNbH58jep2OImk0PUDB7fKDObs+CGI8gZJWhKrYxFa3vRkVefYN0H9hLOc+
 9LmTCtRs
 1g9QYjOlEgrY1dv6smwmH/vZqORSMyRDRVyuB3y8GjbfT34NC2JIyCOcJkgQsYe24/LvEe/VmRNRYP9lCHlFKZcvzWFI2sH1d6uopC/mrUve9JqXs2ZYSUI681UyK7dI/MF9XPE4K586VCRLa72YtzjD+cER964GsXrCVyuSf1KDc3l8cIsSgKK/9crGMVYC2DN6iNr0gCrmL+dfElMJ08pXCRMXqEycA+d83azAw/gUSrb/Z8kg2tLUDaW/eqaFzojbnnSveByqNa3v3pvV1MkUr6W4fcNnfyXSeGcaM68hneTT5v/QI1+eXAj5f87bLEsd96ectEzUSywGnYVNANkqBYWqqg5GyP8gvXdV4XwZzcF/U1tKFxh2RZErQtTjtdzmDmCZ22dxDxAjXnTHfLBKu2xcT9WeQUrqLdj3yqmN+saegdfd+AYUuwhDcZQ0tg3DXfSrJMG0dzY0i0f/t+7hn0Wq7W4WItoxFay/4UJI58sOJ4sFqFlZhEFgy/h6P1utCdJCwkuyX5f8yBqTGEE+/yig6jkpxfMV/mmcmspRpUuc2OCGtgAxzIbcVVjmrJRd9L9Ih4QHIq1c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DAMON physical address space operation set and the core layer could
have infinite loops under certain theoretical setups.  It requires the
system to have different types for physical addresses and pfns.  For
example, Physical Address Extension enabled 32-bit systems. Users should
also use DAMON with regions that have very high addresses that cannot be
covered by pfns.

The issue should be only rare as sane users ain't set such DAMON
regions.  But the consequences, infinite loops, are bad.  Fix the
problem by limiting DAMON code to use only pfns-covered addresses.

Fix the issue in the core layer and the physical address space operation
set, via patches 1 and 2, respectively.

Changes from RFC v3
- RFC v3: https://lore.kernel.org/20261208151554.96430-1-sj@kernel.org
- Rebase to the latest mm-hotfixes-unstable.
- Drop RFC tag.
Changes from RFC v2
- RFC v2: https://lore.kernel.org/20261207153830.92070-1-sj@kernel.org
- Fix wrong node_eligible_mem_bp type name in commit message.
- Add one more Fixes: for paddr fix.
- Remove unintended memblock.h inclusion and kunit change.
- Rebase to the latest mm-new.
Changes from RFC
- RFC: https://lore.kernel.org/20261206214519.85869-1-sj@kernel.org
- Increase the limit to any pfns-covered address, instead of max_pfn.
- Fix the issue in the core layer eligible_mem handling.
- Fix wrong Fixes:.
- Wordsmith commit messages.
- Rebase to the latest mm-new.

SJ Park (2):
  mm/damon/core: use pfns covered physical addresses for eligible_mem_bp
  mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()

 mm/damon/core.c  | 15 +++++++++++++--
 mm/damon/paddr.c |  7 ++++++-
 2 files changed, 19 insertions(+), 3 deletions(-)


base-commit: 273b0eaade4d9d8e93378f7397f45073de6f30c8
-- 
2.47.3

