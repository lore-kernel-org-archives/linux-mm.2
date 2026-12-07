Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3BE6C606A330
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejnvTO+K
Received: by kanga.kvack.org (Postfix)
	id 587276B05F3; Mon,  7 Dec 2026 10:54:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 55EC86B05F5; Mon,  7 Dec 2026 10:54:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 49BAC6B05F6; Mon,  7 Dec 2026 10:54:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2B5D86B05F3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:54:09 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 96A541607FE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:54:07 +0000 (UTC)
X-FDA: 85517633334.01.588A50D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id F006FC0013
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:54:05 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ejnvTO+K;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796658846;
	b=3TtxOfVwHJIO0g1y6M48RfXsmPnnaX8oclvUY1fQU74PqJjmt/AGhSK8UQnOh0BtHp30qk
	qpJXNL7P5IWk6S4CtKIdCzdBY+vV1p1j6sKVywNNm5Gz7iPgejN5HRj8prQy1IQTpcrRV6
	z1+IEaXCOSv4SdCv1Ef/NBhXvJyiBDk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796658846;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Hp3Odf+rv3nIxj/hxZqZ91aJaTdMB8hFH1pRYJtvj4A=;
	b=6lub32+I7Fod0slKaSQxgiBfEsaQ4Xi4K2XXRhRolxw7rXR2TIqax0NxxPXv5RA5edC6d4
	ehE+dhyRTlz+dhc2zudVimobE8zTcvzhumxBJYNDRc6LzBoSAkYEyr2GgG8X9h65y3GVmE
	E3l3lOel5dgXN2DN1ORnOtlLpLzRwEo=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ejnvTO+K;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E426E43CE1;
	Mon,  7 Dec 2026 15:54:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B9091F00936;
	Mon,  7 Dec 2026 15:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658844;
	bh=Hp3Odf+rv3nIxj/hxZqZ91aJaTdMB8hFH1pRYJtvj4A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ejnvTO+KhF8UQtYRGdy/G/+gQq7vwkA41lhSIpIDODvPURGJkKRHwMMY+K4bxj6mj
	 HoHwES7NdNOffCP7PPs3oXwiE/GrkFJ7cjeGOqPRZzSjI+cleIBK5JC0CUjok9RzZ+
	 R5d0zUmIM+Tj4usOdQqXNoamJLCHP8msL2DJcTmXRo63xgLIZKXfiXnnmhjXB1wKRW
	 48mNIXK6nX6YyA5QAvLkMCgylzcwGywM+4fGb50TA0npHfcVaBzMqm7Qz05qNq0YCR
	 WWwJrWY7BJD35z6EeOE5gFvQP9Cq8yasfYsaHaOkdJ+BsYxtP8gb/o5icIh1RNQD7O
	 NmI2FICtC4ItQ==
From: Mike Rapoport <rppt@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Amir Hosseini <me@amir.fyi>
Cc: Mike Rapoport <rppt@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Muchun Song <muchun.song@linux.dev>,
	linux-mm@kvack.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH v2] mm/mm_init: don't shrink large system hash tables below low_limit
Date: Mon,  7 Dec 2026 17:53:57 +0200
Message-ID: <179665882999.3554486.13996662906728025130.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202-mm-hash-low-limit-v2-1-44a8d2426acd@amir.fyi>
References: <20261202-mm-hash-low-limit-v2-1-44a8d2426acd@amir.fyi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 6oqzboqi94jdw67gyoyfkj949er8xtiq
X-Rspamd-Queue-Id: F006FC0013
X-HE-Tag: 1796658845-618988
X-HE-Meta: U2FsdGVkX18HLLRNOQgQ0St3NdxL1wdUBjobjAeaZZjvyr1UsNkjabYW4+4Cw8I837wCv9jJiukTyFkZirMuJRjGMKIjyu2p47138Hb6+Ho7k6dfUl/FxCnEi/zefZHy6mwD8Ms1m/Als5fiYpW3OBOI2bOuDsA25a/Mj100CkgYrKqON2npUTuPg2Aia8EmPMI9icPmrCVpvtFFJwbkRQmmQvMgLMT11N7bqssoP6RmX4uHkGv5brBVZh7bdAZa7hUab0tBvHuVM88MEGoIQb0JCh2o/EGqrgJob9GF/tV7JK/b4Jm1D8oU/LZiDS+DG3NTh7uVURmdvE+sIri3ppYppxNUmpSmkDSDpGVCvPd6PyEus8UPsu3OYlbpbBoTjcaYALG06IcwZKHiiNYI7c1wQVt94ZaB4h0M71WEhEnW9R0MKrGucURZqQJqEBYFOSWQDt6uyvYikig2bjvRg2zqUKdzSgAgB/2cwluh6tSHm6uP46Zhbmumz3FuXVxkxpOTjc946W722eCHPwHm8Y8PRQaUUVl00VBeCdZwZO82rmU6drD855YLwTKHe1kKLmKULw6R8YWclPGhzp88CJgni9HbFHK9vayIXKY7/wsLBLQhr5HzkgaqyCBt1+hhFIpn8kbDA8hfIMCseJykDk2HePC+pr+R8qqBQFh0DLZPkPXF9q3oyVPzRXc+NVVgAM1YKfwvZ9oS0BBRCbTWRRwQsgQiiHI/mjYVUcguO3RyTdlTImKqX8b1xKElY9G8MfvA5hjyPUkdrvHtClMTVcaJbWb1LrMqBQb7kngWd9U2OSUCbiAoScsU1Qh3drbhQhvqXlZW/6QdGU/UWVNZ5zi0WmhGDezMZtsKISAQjvo8pEpuuc4SMn1slAmnOeVD5Q2oUBBHGgMSNYNL3roMXCi4ummBwdUi8NvMhCfM6C1fjYIh7AjSFFwcfFN0RduPtAzjRR4DpU7U3sgJiS7
 /sUPNvG4
 94MLePvF9MsoHuZrvFgbbsOEoRvMl5/WNVEi8eFWb7FS6AmnGg3YzjUXCDsfSUM+/lHR/jlAqYxIDt+MP+BA0CQoEzYhDp3LE6OFsRJKLhWEskdAaCvVDJqrdbZNRDRGcFnLrGDujDLI5/Mova2te0MbctCwp0LZZjX1A+A1mwEbqQj3tHozCgEMy5tZAxpb0XfD71kkPIdy2KfxQ0iaQbq9EGz9Q82iL3OdWKkv+/ZwKV+Tdwj9Pc70SQHkGURZSngaENJHiu0d7sYo+GbBaqpTNJgcA1TK7j3jDQM/lNqNmtMQ+sCPXZPu8eIvjpZLJsZhMuUQQCrNQHRdoraQ+UlXTdfhU3vrwGU7bIsfIdrgKWq7zff+G1SoTkrh3x9T4ekoWGz9LbpwTW/aTIln6rPul3Clmz9goOEzlHpQvqPNmQBP1rhPQS29l8j39hYP3qNteX/71kKqPxS00n+wYPstb83lc7sFlrTym4xOLdMXM6NdHVlBUnkZi7A8zFO4eYr+o17FxknA6fFW2UCkaH70SLvQ9Tb4IjveAW08HFznhhogjb09e6Wp2WnIU04nCfirGVuM6q2XLoG4vPbCMO2msCA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Wed, 02 Dec 2026 09:59:43 +0000, Amir Hosseini wrote:
> alloc_large_system_hash() takes a low_limit, the smallest table the
> caller can work with. But when an allocation fails, it keeps halving
> the table and never looks at low_limit.
> 
> UDP and TCP both depend on that limit. Commit 31fe62b95866 ("mm: add a
> low limit to alloc_large_system_hash") added it for UDP and dropped
> UDP's own size check. So if the UDP table comes out too small, bind()
> to port 0 overflows a bitmap on the stack. TCP's table_perturb always
> uses its full size, and the first connect() writes past its end.
> 
> [...]

Applied to for-next branch of memblock.git tree, thanks!

[1/1] mm/mm_init: don't shrink large system hash tables below low_limit
      commit: ac7c811188aff9c65e9ae64d876a5a7146e26fa2

tree: https://git.kernel.org/pub/scm/linux/kernel/git/mm/memblock
branch: for-next

--
Sincerely yours,
Mike.


