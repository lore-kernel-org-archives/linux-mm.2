Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8926606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 12:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyp3v9CG
Received: by kanga.kvack.org (Postfix)
	id 981AD6B05B6; Thu, 17 Dec 2026 07:48:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 957D86B05B7; Thu, 17 Dec 2026 07:48:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 86EC46B05B8; Thu, 17 Dec 2026 07:48:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 620316B05B6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:48:16 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A94B140147
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:48:14 +0000 (UTC)
X-FDA: 85553452908.27.40F47D7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id ECE094000C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:48:12 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lyp3v9CG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797511693;
	b=3UgGq+N7/KCEGdiz9DEulTLAwMoyL9Y5TdPT+l79YaQy9rJGgypfLPSh0MhsC4CRFaHtjB
	9yeO5a/fED0ftoFkH2wSdnuiwHCp+0QmwLJaSwXHCa9ZOhWTvvA/uY3UDGmdh8wyL8L1KE
	Kpi4+p77K3FhEg//dUdT061F0tli8TE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797511693;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9bQXMyiIsiZ3LO6lsG6ZU5iw87uFIYDBIbvjaSp1m/A=;
	b=dnqqWWi9YknLgB7tWIKN94euiwy3hPjyjnBGtvmxddFPBbRcaIOzlzbQpIuPLasUUcv/3c
	ZpAuq/4okBP67k3K9d3S+Htzk249AJsKkrm5vd3Qomqn9EVjbpasK90SOfktShCZ53aAM4
	eEYPg414D9u5RflxmIqdZqj7Ndo04IU=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lyp3v9CG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4890845277;
	Thu, 17 Dec 2026 12:48:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 049D81F00936;
	Thu, 17 Dec 2026 12:48:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511692;
	bh=9bQXMyiIsiZ3LO6lsG6ZU5iw87uFIYDBIbvjaSp1m/A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lyp3v9CG05RvldE9tBY59qcJAAT1wn6P3muf7D4p4dYthY2nY2GmlMRP2w6qbzhPq
	 oKFdnog91CFsxfiBXkx8X0I6jj1IkSnJMQnOJuIkMnQT9U3cdBJpYatjeG/kinNPJJ
	 1BVcbvYe4hephc0vX30ZAkqcw2kFUd/1LxRBoWXF4Gs6pyJQzce7M4KHBZ8xpKFDzL
	 tbl8ZENvel+UjnYNEbR9C30bY+OsaNFO+XplagNKeWXo6F+FufCefzlnR30iUGopzv
	 W3FMqjJtr+1ZWVh60rL/77EdmrezfZwWJ9L/nXx03Xgrl9L4T80wuXfINm5L24NpI5
	 RCme3aMjMqG8g==
Message-ID: <sashiko-outbox-275253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] selftests/mm: adjust kmemleak verbose dedup test
 to match expected output
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Antipov" <dmantipov@yandex.ru>, "Catalin Marinas" <catalin.marinas@arm.com>
Cc: "Breno Leitao" <leitao@debian.org>, linux-mm@kvack.org
In-Reply-To: <20261216124702.213160-2-dmantipov@yandex.ru>
References: <20261216124702.213160-1-dmantipov@yandex.ru>
 <20261216124702.213160-2-dmantipov@yandex.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 12:48:11 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: qtwegottk61soy9w9sod3ozamrx6ftc5
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: ECE094000C
X-HE-Tag: 1797511692-672125
X-HE-Meta: U2FsdGVkX1/LTKDDE1IFPKgeaXHSrka9qkwDfF9l2KMpmlDQ2A6BqcNxMP76ojHIlxohvPBxRiqhEYp0bHOmbbcEJOdP4X1XFCMUDob5GY8ooFtLYgJTnInLvmcmbWoiJQxmI0X5/AccVTK8SatI0LusDinEmg9fkmYVWG9IvFgezAYhb6eO8JGnEf7Ws8zuJpcwzQ4SwYnT8Bz+gla5lyadgoR0iHdpad+/pp00CNwiq0qeWv54Wa/NDpCR5GyEnqF47DJlgs5E9sMdndRzKbodHH/Quy8PHnDhwneOxCrzogQaeJn6EffSYkRqq27ivjZGpeUAidApN4LT1dIhU0Gtht70J10jsAGCizlO/OQaqKxObc5ke2OJ4H167d/lIr8DFk53hcL15aSvT/tdJmOUCk9Tt/WP9TuxCbPvzpCGV8Z9ORMoHg5wDi2ikrxrIMHU8l6uOsu/8nGgWVnZIRQVnQ3m0qCcx8asdffhRsy0xyvB2Hdkuf+6YrlRWti+DeHCfYOuIhjYgFWbGwQm7ZYF5zrpCNHqi9a7iJS6XG+j/7ksQSrd98AVtQU7vBJ816yu7ke2J64Fp+eg6vj0xJFon0d0F35Mv6wIF74EBYfNQ5sGIPnOPWvz9X+ec3GDmElD9N7oYSsIexGpXXUF1NiFS31Rqwxsoozre+eRqj0f3RW7pj3d48E8Gpd2Wu3QjE/9LZkZIKAOzhaMxFTW1DSWNJ5YAkvdgAJcoSA4gPAieWzhFal3gFLmSV2jTSuRAI3piqNj422D62OJvSkf6AN0F6o1GDW/cQinScs9przHgpKy2Q8gV0Ej7oI2odEjjeVo6O6PwVaOjHUELOSwkiBz2tx+Gs84RqZaXnDY/2dtli9pD8OZaTq8XdG1GG5xVSZQIO1R6GIBPmsljb/d9IfJTiWq2R1P4m2rJblF5Fc6MNz1Dfx+DEW+Cg6XUVBYMfi+raVUAu3U9qF6ocv
 FULCpDGD
 j0fGUlkxLCYp0/ctM70VLIuue79RejE4X4KGj43iQpNdBSicu+v45abqGu6xlnuGE8MhpiNnDsB3onszr5aWMZj38AMI7Ar4OVCyV75dFJLBDQ+hlKHSR4D2bBQcRD+ipOEKlacab2ygHybKerUeTQbz9aZJV3cqfNuVggfsysvE1OptrpnERX2AnzwhF0ImoyM5uk40rCN4gYQ9aLaNAH3L2LHDYVQA3pbQGQYvJqcVc/DYtG/YBBlrxt2arleaSQ7CMPxoLrVoU2USmzWg+gEL0yBfrLWoLdtUNg1ZHMvLDi1ZS06COJ4ga65objkuqzoyajToddI4nqbPvdVlyjyJeJU8fqCs8P7FY0RDGfA/2yH1GotbGzXz75sNzP2LZEJXhFSusXGYigaP+mipk4Tq5VdTsVr+0+ULkdiqAip9zWKbgQ2yUIireuHwMj6QeiLPYtC3G5aZIp9JpUDZoXgHXJAXYlIZlhFaXkyF/gx1d8DT1TBygnjjuXL6Yn1lSg10fKtcK5tDhZ62TyLKD3p8GL+wnPNPTMdWSRm5WmFLi2q2/pE3dIlwfKC3AWjzOlcaSfEbzFo/364OZafXaswHxRIM/k35zAVfZIljm8GuSA4DTa7jeJ4s0Up+nC8DEFGgf2l5EjdlUTJpkmhg5bspSH0HCuNFZwO8coFBFYiFGzBg79lhpJRtfRJ/J2O989AufT+LLFoy1Faq6ZVQlwE/JyTw9zIxIHLFFgNSpAVAoQrHlZ+TsEPEgaA6B6O8LAFJ9KffAKoMNifM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/mm: ksft_kmemleak_dedup.sh misses singular leak
  scan boundary
- [Low] selftests/mm: split selftest update breaks bisectability at
  d30b21b40f9f
--

commit 6f9bcf08e2a102d2ffabe32050957a6c41e7b908
Author: Dmitry Antipov <dmantipov@yandex.ru>

selftests/mm: adjust kmemleak verbose dedup test to match expected output

This commit updates the kmemleak verbose dedup selftest to match the
pluralized dedup summary message introduced earlier in the series.

> diff --git a/tools/testing/selftests/mm/ksft_kmemleak_dedup.sh b/tools/te=
sting/selftests/mm/ksft_kmemleak_dedup.sh
> index d019502444901..256f92a0d59ae 100755
> --- a/tools/testing/selftests/mm/ksft_kmemleak_dedup.sh
> +++ b/tools/testing/selftests/mm/ksft_kmemleak_dedup.sh
> @@ -213,7 +213,7 @@ fi
> =20
>  # Count the dedup summary lines so the report distinguishes "dedup
>  # actually fired" from "no same-backtrace leaks turned up to dedup".
> -dedup_lines=3D$(echo "$log" | grep -c 'more object(s) with the same back=
trace')
> +dedup_lines=3D$(echo "$log" | grep -cE 'more objects? with the same back=
trace')

[Severity: Medium]
Should the awk scan-boundary regex in this script also be updated for
singular "leak"?

Commit "mm: kmemleak: pluralize messages in dedup_flush() and
kmemleak_scan()" changed kmemleak_scan() to use str_plural(), so a scan
with one leak prints "1 new suspected memory leak".  The scan-boundary
check earlier in ksft_kmemleak_dedup.sh still requires plural "leaks":

tools/testing/selftests/mm/ksft_kmemleak_dedup.sh:
	/kmemleak: [0-9]+ new suspected memory leaks/ {
		flush_block()
		check_and_reset()
		next
	}

When a scan finds one leak, flush_block() and check_and_reset() are
skipped, leaving seen[] populated.  If a later scan reports the same
backtrace, it is counted twice and fails with a false dedup regression.
Updating the pattern to "leaks?" avoids this.

[Severity: Low]
Does splitting this selftest update from commit "mm: kmemleak: pluralize
messages in dedup_flush() and kmemleak_scan()" break bisectability?

At that commit, kmemleak emits the pluralized messages while
ksft_kmemleak_dedup.sh still expects "object(s)" and plural "leaks", so
dedup lines are never matched and single-leak scans can falsely fail.

Folding the selftest update into that commit, or updating the test to
match both formats beforehand, keeps the series bisectable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216124702.2131=
60-1-dmantipov@yandex.ru?part=3D2

