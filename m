Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 576FC606A33C
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 10:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xx7oapQF
Received: by kanga.kvack.org (Postfix)
	id 527E56B05B4; Sun,  6 Dec 2026 05:05:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D8C16B05B5; Sun,  6 Dec 2026 05:05:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 416156B05B6; Sun,  6 Dec 2026 05:05:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2062A6B05B4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:05:08 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9CAAF120734
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 10:05:07 +0000 (UTC)
X-FDA: 85513125054.26.EDBF3C4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id DA96340010
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 10:05:05 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Xx7oapQF;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796551506;
	b=A3Cj2Cn0/gCqjfLdPUqQ7Z/eK8uCFXB9/3msdYRduPVBfv59FKOW6Br2+boZ7Y778EMLsu
	4Gz4SpCOBdGGm7I4ZHjmZlYH9nodVzYlzlGBQ2DNToDoeVSzygh4xM/62hb5MOzGLOapQ9
	ji185HsR7Y4XXYNwMySGjKO1cFTPCJE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796551506;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dZ1ZjRmgv0IKT2AdK/ue3OnJNeg9myZy48x6cOEGcOs=;
	b=AthmemvXP9rFDVvZ6KCfQafD6ouakJ7J2rB6or3dGkyHph1gA7vL6ZXww59ftWaco79RFB
	GfPtuI15GsW9RF0KPSOAsDt4XvWeY4vn5cB6xr+1UefugqE6uv6KQ19yHRfN2aFZ6DmBnZ
	Yak5llUccEw+pAMOrGf50VKGq7scRmk=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Xx7oapQF;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5D1FB61239;
	Sun,  6 Dec 2026 10:05:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D56721F0092B;
	Sun,  6 Dec 2026 10:05:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796551505;
	bh=dZ1ZjRmgv0IKT2AdK/ue3OnJNeg9myZy48x6cOEGcOs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xx7oapQF+ANleY7LoCIQbuDwv0a9S+iEQFEdE6FfUi65jCTDkmdCP+dFUzefHQvpr
	 HSpkpk14Lj9inMzrFwYxci5HLON3/mco1+RW3p8JSQVk9TDIZREsW76+qkWZj3Skpu
	 TUTp9jwx5GcNKi1FS0Xot9m33axD6CfIMnrukzjqAgAzt9ynyG7L0I+HNnuO7kGFWJ
	 TOcdlHSsP4eZqhJdcTcpgXuSjvvrqkz9UPe5Rv1KUU6GHQ3pgh85yyP8x1RRIyY2D2
	 LKtZ5YCzKpywO6qnodGKHh3lh5weJUAV9FsnNCct04/E+ddrjUIG953QkxVYEJhq98
	 g1CjmV+u3F4xQ==
Message-ID: <sashiko-outbox-252330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] selftests/damon/wss_estimation: handle early
 access_memory exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enze Li" <lienze@kylinos.cn>, sj@kernel.org, shuah@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261206095226.310682-2-lienze@kylinos.cn>
References: <20261206095226.310682-1-lienze@kylinos.cn>
 <20261206095226.310682-2-lienze@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 10:05:04 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: DA96340010
X-Rspamd-Server: rspam03
X-Stat-Signature: 66pkjm3ba1qjpcez168gjuxjzew7p8dk
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796551505-339411
X-HE-Meta: U2FsdGVkX19o4EXIhMQ7ag4mhFZtL+C1bu60w7U95N3zuWczcyhRCpyvT9W4cuXqBC9pJOGFFqIOS8duEQwKp0QvCR2XcSPDKfuT0VRyUUkA8xBJDmcu8k6t8iuWVeE4odkWj/3mW4U50pDg9Izf3KU3KI4Qq2kdD/wqMsepnAfkfS6kGMDKBT1Ju+e0nPwpsu6XBop0HB8llExojzOZIRiHefuIMiECPha0KVca8aPxKWg86Fr/UiYgwIrSRDhjtwuyaWVw5BX/+exO14lEXBbORH0msfbzI1lcGJDRHWy4W61037RwFF1r0dssDzQLe/1+3b9WU8EXVSzWl6Lh9JYl4xbm9xjeAtCZw778PqcABaHfjbxIVhVLtVA+jjp3qH84hnCcF8BxYLyKNtJWc1WxiZZFLjSk7kJ3ValOzWA+lCyz3qPR6kuU7R9LLxjE5VuqJvFy8OMds8RTJ1uFfiawpX9z40P5JJzTMfn8K+sKVwn0CS2xHibqIP5JkinHmeuZwwRyGtd9YUglh29Y2mRvO0+7Gnvv7EF/6HOiQULAVbSSQZoXvlheN9LOEXvsPDhJWNIO4+QHESrTeVq9vdUXhIKUYq92JrwP9nDYKYEkyCeuQ9SlDw96BMO64zNAacLRg32nFLgX11NkZq2gszrBDgar9+S2WMwRdeu+v72PIR7evW9Nxk3lc9SdemTyxE1MUoCJpqMx6CXCcq3/RnvukzMy7lOmgmSM4H0AMuvAVmPdTxmPaxE3M9K7tYJGuKY2taTPRJPGTbqZowWpSEWLKuUsf8tyYBZ1utXu3io7BGPTU/Y98SqoQaW1zCQRvfk1Mw8McBkbsa7t0WLeHTFEFYi6/uJKLQJUZc3scKK9fzAeoDoishtoJp4SrAjPWdmHoxvxS4q1qjDwMi1rPF/x2PAHFrZ0icF4UrmEmQTh4vwUZGZgXXwgIK1a+oI1t18HNt6ekbAFOLc0kvt
 TPbqKigd
 6kuJa+ot+W+lvwzd+BajosdrgyIRG360YKASi/fFOzoDC5gabxu08ajnnQikHzIaBZmD8RmfSobyFgCDoacOONO1wfQkXKOHJG0hgGnVG2G8HKXhaPRqTJWRfjlILX1V4LGcZZ0qc04VEl3S+TtfFiXk/Nbd2C4Gs4P2+2/wv4HSfw4BWXFJin6/F3uZEM8oZqplpPPwzQ5Sw9thOmSVGAxvt9RGFrEyIt/w/o8tDVCS0lv1ku3gBJQNqY0dPexP5JUJzj/L3u/wYR+G2/C1F7KieVEGk2jaGJsM7rJg0dnQu1FgzkFDNmHXsbweSIqHYy4A0e8JWG7yFusK9hoGSQTZpMpVCKXjP9CHO2YqF4VqoaEV6wzadQ8jWMpXnpJN0P3wqWoTiONjqbY+8Kp3/llT+jb0mysY4mDqEDDW13ick+Khq1geIaHwr7Ci2gRCGevNb7tETEN24gpE1rt3l9bwGKx40TrxYMaPJfPPtiJ4VGMTps4kIKwJLna5f/U+/02nyHY7t6pWnNNL69TtClyvjPmqttz4UrdB4/9Skv1LKbHpuzitrKvUh10JrqpYjdQV+3JAI1bPSXephLF74zWiGJJ8sFtHVOPgs2fOx4Ny7gFO/xaXGJwn0w0dSOFd2yleF3OwUAtqzeiXPbd60NsSiaCqCMt9fijbfzc8DsV9QHAVavM4Tkr7a6qPEqAoAmVSwyD1tdKLhAqCGwrzKvg+iFdrFmtPVrh7TUq/7j+eNgDpBcrdFGksFEnMd0UDk5JY5XZUT37nbX/gWJxbEpwBSTR37ywxbEfrr6wavNNuNdG3cSsWwElWYqRA5VxvoAMnhY/bn2hFc3yo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/damon: missing Fixes trailer for wss_estimation
  IndexError fix
--

commit d0d0ca2f5a38e98b65191a5b74fe1f5bad4f5ff2
Author: Enze Li <lienze@kylinos.cn>

> selftests/damon/wss_estimation: handle early access_memory exit
>
> If access_memory exits immediately, wss_collected is empty and the
> percentile check at the end crashes with:
>
>     IndexError: list index out of range
>
> Check proc.poll() after the loop and fail with the child's return code
> instead.
>
> Signed-off-by: Enze Li <lienze@kylinos.cn>

[Severity: Low]
This fixes an IndexError when access_memory exits before any samples are
collected.  Should this include a Fixes tag for the commit that added
the test?

  Fixes: b5906f5f7359 ("selftests/damon: add a test for update_schemes_trie=
d_regions sysfs command")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206095226.3106=
82-1-lienze@kylinos.cn?part=3D1

