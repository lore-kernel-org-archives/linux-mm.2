Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61432606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMHcCMuF
Received: by kanga.kvack.org (Postfix)
	id 6809D6B05B5; Wed,  2 Dec 2026 03:23:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 657566B05B8; Wed,  2 Dec 2026 03:23:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 594FC6B05B9; Wed,  2 Dec 2026 03:23:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 378296B05B5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:23:37 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3184D1A0210
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:23:35 +0000 (UTC)
X-FDA: 85498353990.11.A6C4E6B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 79291140005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:23:33 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cMHcCMuF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796199813;
	b=yX/dRhSzChtaufDeV0PMt42iwRv5sDKWWpsy05gbTgpaD5Dz0/hqsE1hKlRct4Jd1WbUzE
	XRFITTjS6onrjDVS83XcSBbVzBdafpv6r4Zu8/bZl+kR8kLb5BSCKMiJwX6IjTmZGY0Asl
	qdkpr1LlSp1hO+djdfDeJaDq68HFKmQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796199813;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CpACh4nlGWIknLuQ8X8tmIOKzB9/WSwKWtOOz27dQtE=;
	b=7lAC9HSSmBnSCLm3bRunTw4D9cdNcGnNTTAJBprSHOwGLCi1Y9+LBI1z3qZ6XJ/EOLlzN8
	OMvljWw9Z6rWzlaATEP11fEcGaWs/ozPa1gW+S21m2wFAELjPLjwDuPPG964Tp8pghsld/
	zBhdZkbws4Sfow0Ixom/MqcS9GFUvZY=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cMHcCMuF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E16FC62648;
	Wed,  2 Dec 2026 08:23:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BFDE1F00897;
	Wed,  2 Dec 2026 08:23:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199812;
	bh=CpACh4nlGWIknLuQ8X8tmIOKzB9/WSwKWtOOz27dQtE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cMHcCMuF9dcNc9mgIZfgLXEYHuY2QJFjhnXDtACiIc6S4NGgijM+kLpmolqJjTsWG
	 uWTlcnaA+OZ8xg7NqV1hN9xCDv/GHnQpmtiEHpvi/9qXtMEnaewl4A7+/JkKgPRIZW
	 7KtuKtRVPQODDCnorlx4DmlyHmYOvRTl7MaZVlaI8ocv4Y/H6uDiU54mprYKHAeChX
	 ZQwN34IaNhIDBhFDz08zbep6P7ecsRJ4wmXzle4FCHefpWy336c8OAJA43X9lWpn8D
	 XZOD99femu++GwcPlIcUTJdsq+GgirjoNHhI/y6xYZMx1Zmj2I9zUkHoDT435tZdtq
	 7Zb524DzNIDcw==
From: Mike Rapoport <rppt@kernel.org>
To: Artem Novak <artem122novak@gmail.com>
Cc: Mike Rapoport <rppt@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] memblock: add missing newline to mutex.h
Date: Wed,  2 Dec 2026 10:23:27 +0200
Message-ID: <179619979332.1045502.4663425821618330209.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201093016.29746-1-artem122novak@gmail.com>
References: <20261201093016.29746-1-artem122novak@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 6sxjy4h3fa17t45grz7dcr8bixpisami
X-Rspam-User:
X-Rspamd-Queue-Id: 79291140005
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796199813-716592
X-HE-Meta: U2FsdGVkX19t/lrF0diR7dXjJ4fcwvg03l63xZ3eAW8/iuTmVUt8IGbNKliAo26e+aEdPwWQvC+zIF0S43uRzx44LyzvIhv6I39KxhWPJy7EVaRY7ElpcNd2uUTzUmy9kBycx3VNfWIXqm40GSC5yrxAP+18aDnC3a2AjGfORJzP2/Oi8pIuc2jMRivm39YpMzLjvde4D2KleGXbCOKW11kpSFU7Yh0kFRQoL43I58f+gdD3uSIyl7FreFkg1jaL9KvOSLI7MhrhcQPe73Adoon6J0Da7CLysqcUj9cio8HGXB8QaOgaBpilpKrphWW7rsHKrK6/TSDgGob4Ioo382v0pOQB99j7cYmvahmDRTauhHrvjDCGCbAtf5B0z1cQN8xN5J0RhWqKjDNZEIIZIoxLIbaIurNAvYwdAKFSTC2A5hSHQ5TwGI2jf/RMp1DVvO/u4nWAYDrjrmn0EOsVvyALPcFJ4X+6k4XFOOXlTjqRL51bUUw/eiaXi9QvV3p9D4PybfGaMt6SykJqLMv1MdCEB8tqBrld1uxpjOWItgghHy0IeZ67p8qzbfbVwG8EhbhBN7LXezbW2nY4EOf0ZWOPFC7ROsKQBHzTYsxvO3sxCKXZtDfCy80vqnSZDalmZWb7BBD1e8GXhhjwcFOILnArJ7ONdApa7UxUk+IloKbioT3eM0bUAR1QFTd7Dihd5XkMcKygAuY3BMwcbcNFTaA1keZjSjbB+YAF5WFG6yZyb2UWmYsshOn1y9gfsbIAruI/lCxThoT7n77PuxcEcW4NrXtpS3suXOonZtV0ACBVfr342OKD8pKzWz7+58vQbcUORGYI9ICpMSi0rOrHnsGO0X5VX1bjAKV4o0a97NlfRgqguRjUkV8KqplY5THc7v3O4QYwKiITvomICZgRv/k02Xkxsj2TWPIxEpMVEiscWg8PZPth6dZKfQEXa56iZQTLxaRpUxvAQPbs9lB
 jkFJR+i2
 qX3lwH9ygewR3wFfuUL6gW/vT1vR+HQsdU5axRg5hMW9A8epPlpsENvaSSt+ECkPZ7eB/yhlvDpVHNO1L8dzkvJ6Y9FgU/vCs6KJAWMRWb+9dBaXtspTW/ac+WfWcXF3+W+VCYFNX4F7k8bkB9WRYqjPu+OjH7MCFKw/kUxwxaVipUtl8b0upVNyqavC8ykFL1EYrP6RCdQIHVPY/rvSWMVJE/ILeyIsqs5lAs8d7pESNbWY/THU5ZTq2sPWymDZjxrP5VbjX9cbB+j4wpmjJjCZATydTsvf2WAfW0gKwBh+qjbXDVyp6xyoU2+bITwAQn8MurdW5a5wvoqmq9xxr6hccQxQ5+Sq3LrDUCaV0ieo6/NpaUOY02GYMZdRAsF9ZdJEN3bRMwEmBtZH0LZtgMlHubZfAgjnfrwjT1Hev0lNYeCbp3TSJ1OnhwiApAsNglMEvRVt94BgJegYk/sHOrZFWiQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Tue, 01 Dec 2026 03:30:16 -0600, Artem Novak wrote:
> Ensure the memblock test mutex compatibility header ends with a
> newline.

Applied to for-next branch of memblock.git tree, thanks!

[1/1] memblock: add missing newline to mutex.h
      commit: 8c6404817a9bb2a40a259df9ed941ead8327d188

tree: https://git.kernel.org/pub/scm/linux/kernel/git/mm/memblock
branch: for-next

--
Sincerely yours,
Mike.


