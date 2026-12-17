Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA3E4606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VlDLgk51
Received: by kanga.kvack.org (Postfix)
	id 91F1E6B066D; Thu, 17 Dec 2026 16:22:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D6EA6B066E; Thu, 17 Dec 2026 16:22:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 770DE6B066F; Thu, 17 Dec 2026 16:22:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3CA386B066D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:22:28 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C6073140412
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:22:22 +0000 (UTC)
X-FDA: 85554748524.12.7FF9E4A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 2E698120012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:22:21 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VlDLgk51;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797542541;
	b=8XvmyMN8G3vSCrhbM2CbzLf7hweXLM5/RGuQlw0/V7p6CEx1LA4Tj2974tx5yZCdv9rWMF
	hXYwMkZorX5TLKpuZvDkRXjSSDFji0pjgYUp0cPxIdMsDnRvFddWCTDEFey9dxoVTIR6vH
	w2Bq5Fw/50c4aVZtoNDljNnT+rS+TFs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797542541;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VokB5l2DvQVus0uTWQJ/A/lH0nA3KBCm4mCTRFy3yio=;
	b=poNxl9DW/WWZykREkdPWhvCW1rHc+EZifShrV28EtCQt+AyPfqT4O1uS3+uy4rTBwue4PW
	6v7DFXHv+nzWNBl5zdVyWAhxaEZupgxu43ttK7ye0VJM3wJ0/y3vesI1avm6mKAttwOmW0
	WxgBKNhCbdfYTx6uHNMmPhDKyJWrgBI=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VlDLgk51;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C6A0C611B8;
	Thu, 17 Dec 2026 21:22:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A15011F000DD;
	Thu, 17 Dec 2026 21:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542540;
	bh=VokB5l2DvQVus0uTWQJ/A/lH0nA3KBCm4mCTRFy3yio=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VlDLgk51n0ohoxXfVNmJKy5i51WfavS4y+3Zydn892qrL8r6a5EFtffZ23065CCd/
	 604/ywUdLKD1wYfZ3r9Y/6CfjgNg/6rIKHEiFbvwQJIDmAUjn8ADiwxodDvcLlWpbl
	 c4i/Cd0b83NtgQkWj+Y+RYVjAQoIcF8HotYPye5qzD1vZyUn+KwT5qesIBN2gsSHgp
	 wte/oFNnZ0hTnzJfprgQRNcMWxLIaPuckeVg9AwhnmRabcuAyo52hRtjj7khO90GEx
	 Fi1SCzS+EeOtnVrHa8LHQ0F88HJ9q1FhJvl/i28cOHu9WVpvKWlsjb1HrwwEONRBwv
	 arozB+T7+6SNw==
Message-ID: <sashiko-outbox-276237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 7/9] selftests: prctl: Fix check_is_name_correct()
 logic
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216-tonyk-long_name-v10-7-84c6c6e7172c@igalia.com>
References: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
 <20261216-tonyk-long_name-v10-7-84c6c6e7172c@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:22:19 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 2E698120012
X-Stat-Signature: ydft6dhhdz1wsdkqorfdwhbwms9hqh3f
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797542541-792315
X-HE-Meta: U2FsdGVkX195Y84VH/ZjDC2tcpmZ3kK/MSIY9OQ/EWq6BbCGXLeziwdry6K1JN7vgVw0OoaC949DgDCn7naS5iObXFZuYcVsBYZTA5ZJkzr17sNn7c58lCe7TifaBBcXc3JumYnTT6uNrMjkj5x+tdn/ZYXNH5REd4luhEcYN3urZb66huzeWq8xO+GPE0NwjcY9nZdSfZw2FCBG4L8qk+ypW9SSa1VKppJ3klmgo7FKfMFYXxBk7jqLg0tTH98DIeyk2LyELQxIMwrAW/VMXbIETFyiQokZ5E7xyRLzJ8WEdTWPCcwaFWdf8fCgCHLwl7gK/xEsddkw6Ezxubd4vN0lSGwnBsIOhSjuYpqQesSxW3Rbwkv6kLlvUNfKY3/V1LHgSg8Lq977FzUhN3/3po+smjdtZqCxS/WVcmv6I9wwEl2MxXtGJFZWrmuaO3TQOAtvEwW04y+UxWECPm+AVBGi1EFQSbrC2llwd3QX7rpRX7Z3kIoWs4faQWpys7SHiAV/Du2+dbic6Inf5cuFRwW7rIWq8SHMDsZCDFqmQJgSVwm89M/NUoC+PNtgXPWrRzYGPNmQl3Q13RbgGu1rcjqkQ0GRUStYWsIlrgUgTGiLXdbE98DzaEo6pyIM41kVtag3/xhFgWpLYmffjfIGkvFQhHmGj7rCvseqDJnbLix+OmTQGtwJgwAsGN4+ipgRxm6jzzWqKZabxF2wq8GsoUuWLana9uCP/cWeBXEmflXI0A6WRWvp9mOY+c1iXSuLn7rZaPIooO1hopUycDtqBKX4dFY18oDhlq9Y8180qhI6KX5Eoax8IPMzP7382X5ZuqHQayoc2D3c8cHhW4D/SBt2GP9E835LnBU80VZLdIXVsFvSYi3TKbArE32jk4xBladymGQQgLb+surwyQUZOS0BMlUx/3dpmz5zqBD1Wm9a2HTTZJACk3mJZZIRdkPeWxZbdiXCMsO77Pgx2GC
 9aQRL6k5
 0FBOLU3Ib64JnpEHLX8EyQ33S7T7rJ5hRrVY05MA9ItQS5i9dEJ6+Ow4+bXy96V6vzS3nVke3QFTcfYQgrsAerWuycSprWakLLem5YPBvh3Xbh3H3hfNx0NAwAx9ghxc59KNrYUbPIwcJcWtdnuLK8IRTGfZwqzC8NlcPIKnss+hALouRHE+Few8XmO1KAYweolcELpCCPLz4uBGomCsUcDSit3NN9TEBJauEESjos4t6FCmO1qlXRxmi+qYbF/BAMiv4SDSVxDtZMXCRW6pdwZfckUGZafGkUJXXX2WVLfMviA4ucCRiYMwmwcKvNSYIB/O8RmhCi66J9MhpEcqjHw9NnBkbD6Kuz3/0DZcUO7BwKQZux6jyDpj96CXGDHMuyNKptpwf5kxUxTS3VQwGsWqlO+b4nhjART1jR3d9I9ASnVHaGCxdIqkdpYBYJzGczfFPJXwmhCq7Uwa8eLBGDyQBDAqFc+CcJGiZm3GyfdRg7tt9mKX4NqyGa1goYBrjJvmEM4yzXJZssK/q9OPiGA48NSzsG7IgHcUsR48yRYpfUaO7CGezs8fTGNHJgtv3ElAnhGyQZLbCFT8KAieX1b1ZCOWNsqbERgcG0OlbW8jHIrr1UykNF+QxunCZiXDjNzFL5YnRnFOLBgruqTzT4+XXTloUgYLT+fuCbLp3IuyxQu49BqSLHt03/QUJu3JJNKztuMxF1MqRWVImTRTKR3KxI8EUWJ8DmFiIxBsP4htbScsgSwbG2d7Vdgv0Il2plJubYXg1uheZofJILzo7luSAR+Tldge4onmNg+EEFjdBxNNVhZxp/PSJQ7NKB5N3+jO5nZ7fqqjUHZqPQqlSBNHZ/iOH4lNgpP/WC8eex3JY6SJVJfUpJg1DeJPdK7g9mRfTJ2cMTv499cvGF9blxrcy5GVCgDBbLA9adHG7mxwFaRM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/prctl: check_is_name_correct() still returns
  !strcmp()
--

commit 3c429b1ec9fe850bfeb7c0ce2b7940a1869249e3
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

selftests: prctl: Fix check_is_name_correct() logic

This patch changes check_name() to return 0 on success instead of 1 and
switches the assertions in TEST(rename_process) from EXPECT_TRUE() to
EXPECT_FALSE().

> diff --git a/tools/testing/selftests/prctl/set-process-name.c b/tools/tes=
ting/selftests/prctl/set-process-name.c
> index 3f7b146d36dfe..843500051b13f 100644
> --- a/tools/testing/selftests/prctl/set-process-name.c
> +++ b/tools/testing/selftests/prctl/set-process-name.c
> @@ -74,21 +74,21 @@ int check_name(void)
>  	if (res < 0)
>  		return -errno;
> =20
> -	return !strcmp(output, name);
> +	return strcmp(output, name);
>  }
> =20
>  TEST(rename_process) {
> =20
>  	EXPECT_GE(set_name(CHANGE_NAME), 0);
> -	EXPECT_TRUE(check_is_name_correct(CHANGE_NAME));
> +	EXPECT_FALSE(check_is_name_correct(CHANGE_NAME));
> =20
>  	EXPECT_GE(set_name(EMPTY_NAME), 0);
> -	EXPECT_TRUE(check_is_name_correct(EMPTY_NAME));
> +	EXPECT_FALSE(check_is_name_correct(EMPTY_NAME));

[Severity: Medium]
Does check_is_name_correct() still return !strcmp(name, check_name)?

Because the negation was not removed from check_is_name_correct(), it
still returns 1 on a match and 0 on a mismatch.  With both assertions
switched to EXPECT_FALSE(), the rename_process test fails on a working
kernel and passes on a mismatch, breaking bisect and standalone backports.

The change to check_is_name_correct() ended up in commit "selftests:
prctl: Add test for long thread names" instead and should be moved into
this patch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tonyk-long=
_name-v10-0-84c6c6e7172c@igalia.com?part=3D7

