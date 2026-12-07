Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67802606A690
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/MKB07D
Received: by kanga.kvack.org (Postfix)
	id 237786B05FA; Mon,  7 Dec 2026 10:59:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 20F346B05FB; Mon,  7 Dec 2026 10:59:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 126116B05FC; Mon,  7 Dec 2026 10:59:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A00FE6B05FA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:59:30 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D7D2DA0955
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:59:26 +0000 (UTC)
X-FDA: 85517646732.06.BA35C91
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 3638640008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:59:25 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="P/MKB07D";
	spf=pass (imf11.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796659165;
	b=a7RwKrXPvqheU9CshXWTZ6n6dLF8NSbS/jS2MiunvWeQV7i188027YeD5cw006X/1JX3rN
	2Fg35VT0YbiE8XF+4Qrra4iSAzgKTSBtrLc+k6dKkLiywSR3fe2IqNH4m4ZCrv3kBtLv3w
	2a6DbECFfmIp8e4VrDuHjFtmmueQAjU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796659165;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OFk+KRsvO8ZIZj6EYUgAtMDLKj5swAW1gHvqqGN5+2c=;
	b=PliiBKksOzDiguJP6/TRRRqdc4Id9cY8hw9xGH7XdO+vQ2+fbqqMqQODDYnqSdb7T1Gqt+
	tWHHsiKfdu7Mt6eDHsmm4YK+0JCZ1q51Frla4PM3pfEX6NiZdhRpg3s0XDCMwfkdfn7eEu
	Rr0wpaCJ6BaKp+97IyRv5lbLJ1ziZrA=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="P/MKB07D";
	spf=pass (imf11.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5F7D445357;
	Mon,  7 Dec 2026 15:59:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F6371F0093B;
	Mon,  7 Dec 2026 15:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659164;
	bh=OFk+KRsvO8ZIZj6EYUgAtMDLKj5swAW1gHvqqGN5+2c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P/MKB07DdtOBPe/Cw0TRTLUeINT5KfEx1CMathWr3daks8TiixjW2daug3EENoyrU
	 1319wFlhYlyOyuJIS47CyKJQ4mkOhsUYeWjH+RCLuiZ05B3+K6w3x2OSoldPK/NFxz
	 P9G0xE7D94pN8YYD2PxknXSjUCVWjwJxcNWFd4jDsIjIkbpirlE9C7jwvgJ+tl6+8L
	 U5o+Lu//ffhq+uaGJG+9y7K3ljsuCXDNemCwqUYG0R2B2AhWzTuuuj8vwvf07N9IUa
	 DJ41IDAQ+3FVyrS8NFcJgBJ+WGjy+sagerLcXwBRX557ubuoHTUNFKbQMy+B1Yo8fj
	 LkFojELTiokbg==
From: Mike Rapoport <rppt@kernel.org>
To: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	pratyush@kernel.org,
	Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Subject: Re: [PATCH] MAINTAINERS: update Pasha Tatashin's email address
Date: Mon,  7 Dec 2026 17:59:18 +0200
Message-ID: <179665914819.3555821.10367942906587836246.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203214140.906970-1-tatashin@kernel.org>
References: <20261203214140.906970-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 3638640008
X-Stat-Signature: ceikat6bc5etzgs5dz1ntrygc96ze64r
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796659165-539314
X-HE-Meta: U2FsdGVkX18jQXm2gs6TpIDPmdd6YxHQM4tbtgUGUVL0R9l8NXFjbJ92zJMbvJjfYaC9ZO1YiCuXrI6F+P9kNaAEUUgF6SFNjAphr9EZN+FN7LcTQP1QMBTwTCvos0pGbRhVF5+qTI0c8UNsLX6/RNiokNOrF2w6pvwxN5e0zLJanyoMpkbMHeG2sJd/gr2lGovc2ZjrWcSwdj6lhgg71ltV7y8HU7NMn/ldicTsQMspj6+tKtGpeywfoO/Phjx5ZPm8nEZ3OxXb46ONpNGDDAPpKj1ufeiJhGjCxwWeCcZQmc2mwmyEyHduzybz4Hc2F7o+E7+W/NKbbIvr0KwHe9/SgjHaHjfSNLtDVmXBdCaFgmcytd27HJ8jemQavc9ZM9OdouBcKSHOgckTyzRZKR+GL163Zs7ebdEGkuxW9ZDDXGKcinp96g8sSnFYMnvNnDfTVf2cKcybxgYfUnUyJoaVDzS8AqGt/kp36dlk2tKMbwo19gBJ9eryqlFL6DSmIzdnc0dwKta8DvAL6LtxMiUEg63GCfdziI7Bz6iU4+g5RZ8nYa7dVWjLin2SWZ1JJO79WEtwB49rUIlSWrlZPaRR6bOJ34pH8l9TcjvCeH6oHh80dNJRjkBTj7Cj1hE7Cygu8bcTvcNJ6yD3YhlbxnrtnJfAxFGQYQk05w+/AwYf4WuM+qUGu508vdy1h/SWjxg5EuR/oHI9G4OIdq84FdBZGxgYmNnNVAtawKSHN1V6NcbJ+R6n3IGhAjb2cK85rki4+o71zm9/UkAVV1YE7/SQzBjdjq7QDtZO9FEpHVJ5uf64wQ7YQ81PWFbU9xFoCQ138Use4CN4mD59FHTL9rGqQrmKzjwDW1rMmNTU2MyYdW3TQY4L9Nh/vxd/WfSq0oKFh5JnnioOYqv9AMM3sOMNFwjCxZI3xGEff4Zc2sDUg3IBzeUNj9d2AMcxTb+QvY6uz96Zf8bcgveXlIH
 9KA4/d+M
 VfmkB5ubbtOHKTwrNfIrYl5v2LEx/YYR4dfqCMYkplCi1MMCQCyGU++702XIIX3spHcmuezI/Uzxk4Ipk4t+DzUmQfKXmQdpZAx/KuKvENUBzdlsBZEhlrWWfbAt2A9g6QUKTBAGD/IRoS9XV4zHsaADZ8BRbsDw2ro5s4j03KhFsfpbhcuwXS9BJXZGivOAnv50C5uT6/mHoJRsRToJ6AWzyLTeN++n7nlnfpksKyaxrrKXw5+F8yDHSsetcY+TKf5Pc4yc8hwlASe23aPMPx/lsPoKsjnTw737j2ySfM1b/MDTUCYUnbHu6/8e4CBbZj4b1RviyVMv4X2OxTg3Yz4GAKr+03vQbPaLf95ghMq/C4Tu1+dy1SBImfRqkPjyP3KchqKNg0mQYByNiPdUkYBMckDWTMyBTmc3JtGrX1lxr2HS3DvvwNLGj+DnQ8JZqd2eYpwkBfTUiCcnSIjx//XOvroPtzUhdRgKshdG7klQD5Rd+XpLczgYB4PfK6rHJKh7xhlsHCYEAB6rqvdnEvuqzJQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Thu, 03 Dec 2026 16:41:40 -0500, Pasha Tatashin wrote:
> Sending larger patch series through Gmail SMTP has been running into
> rate-limiting and delivery problems.
> 
> Update my email address in MAINTAINERS from pasha.tatashin@soleen.com
> to tatashin@kernel.org.
> 
> 
> [...]

Applied to all branch of liveupdate/linux.git tree, thanks!

[1/1] MAINTAINERS: update Pasha Tatashin's email address
      commit: 8c7fcdaa1f2b6106280afa6935956e697e2a284e

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: all

--
Sincerely yours,
Mike.


