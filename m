Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A8BE606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 11:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=joStTsSc
Received: by kanga.kvack.org (Postfix)
	id D8C766B05B8; Sun, 13 Dec 2026 06:28:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D3C836B05B9; Sun, 13 Dec 2026 06:28:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C040A6B05BA; Sun, 13 Dec 2026 06:28:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 94A706B05B8
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 06:28:23 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 314EA80D5E
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:28:23 +0000 (UTC)
X-FDA: 85538736486.20.DA1C5C5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 79CCC20008
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:28:21 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=joStTsSc;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797161301;
	b=5OBYdbwHWANyeqj9oWpTcyXwLN2h2THRKae1A4dtpGOWHZKspocI3TDeBQ3Hg2bndpdThj
	elUkEv2sOyNZqWeKqBLcuppV82aHaTHkrbmwLqXmsOP46+et0sIHCq/wXlSYebGfWV9AoG
	8Z7tyk64oW3LfuDxDoc9y+YE5eDA2q8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797161301;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hfkheh2knL6hITg0zL48o5DSdOY/mZGJOZHOdskGdpg=;
	b=xUfJf475KgqgUjS3nZQLAV+jqJXEwiy9nD1hat18Qnad+WH8o65qgKQaI/HN8auTXBQFbr
	qYvgW2ps4x8+zmQGjFNjv8+MkPf7hGZlOivnhQbObSpnjIG4RPz3LIeDlDBPm1yG9REM+1
	f/tnRs9AX7qWQwzmjVhg3ItMVY400yw=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=joStTsSc;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CD0E544F04;
	Sun, 13 Dec 2026 11:28:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68A811F00936;
	Sun, 13 Dec 2026 11:28:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161300;
	bh=hfkheh2knL6hITg0zL48o5DSdOY/mZGJOZHOdskGdpg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=joStTsScw1RnYb2Jqy8z0KmhsU5RYygn2DGCF0JqKYf3bIXgonaQ7bGdQtgV56h86
	 wZyVPKgK+w6cqVJDtBHWJkPoXN/UfctXdmyhdz4oHeztiLvv26nuWWUPV/HAymdPSJ
	 5aH0nAK0evl2dLcf3K0xEKXNUsiSRgIG+MmGKg4kI1Ys0RA7ZLdk/xz8feNc1WgPKo
	 EeSLQQCwsK0c6C1x7BS5+atokFfpbIer79azuTDWoQ0HMZfyspytVyeb5mzijoOP0b
	 VPHFkVOAIPZ+QAUY7SwIZrd2JBYtcTQ5fquB4irfFIwh77XO3f0cOYmq70TWF7Zn76
	 XyNg0VxMOnO7A==
Message-ID: <sashiko-outbox-266691@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 23/23] nitro_enclaves: Time the wait for the device
 to turn off by the clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Stefano Garzarella" <sgarzare@redhat.com>, "Stefan
 Hajnoczi" <stefanha@redhat.com>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <048b048e427f7c3885abe34ba0503ea6af7587a5.1797067714.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
 <048b048e427f7c3885abe34ba0503ea6af7587a5.1797067714.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 11:28:18 +0000
X-Stat-Signature: yimubh34qxzgewk5aojzdn6aicpjxrxo
X-Rspam-User:
X-Rspamd-Queue-Id: 79CCC20008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797161301-984801
X-HE-Meta: U2FsdGVkX188cCce0tMcpVMtYE1NQDWPujgc/JO0Pg2goWSgvRwvi8Bwl4OgZOl2cxhbicnu/jqLuITSf4IvM8liajCSZ9bxHyEdn9PBcyXOWOOVHnXpm1lJCLDzXGBfBqNgLBq37NDRjmTe9ge4ATv+r09/KI//BsXyK9q4b4DDV4P1zqCk3lZ21ndspCL49WxHKi3I58iexcPqJx0enrjsADpAanmgiJDe9RGvFR0j5770a4RSorEkmdbnFVxommuSFBAwod2pnNlPlPunzkYyRWa+bTbBj8Qxwhu8RHvBxA55xf5BgBNV3jfzqmH2194oafogToY7HTrx3Ng7iGGvTCAYw8FRyeSF9XkFzt3wOpWd7ohriJPgJ3o4n9tX9pBg43NXhLYIdhr02BVfYZAOoS0De4tVZimjgMO1rTIknR1He6NOCUeunrncKv6bAiCIiQ/SS+WSDf0/NEN8ntoK8rQ1vT/JHkYpm0nzDhzkYCOgr1iAQQeKzALVKIbfIpvVVlbcYn/gKbcObsdguNGCxaPdxuQRACrAdYKGzJLdB8WG9O1D6wwrillIYE47X5YGoF7BwZv7R13puMupRRAV1QUdTlFwsp5k9iIxTB0WLiFxD1EE/m8YaUzNqzLGY+5pJZ+ZCCPimSatjRPBBOAqZg9xufLb0ds353uyOUZkVpQS6qLueio1mA2wb3RBzRomrPwwAOTPGBpyiihP2MTOGA8mcIVSaSUunzcraV1H/6YdiTtjOANjDm+rgH65LeXPUuOFe5X+HQZXfuR+YWJVQt547pVnqrreeXFIN3yTdjQm6h9oegVXjOxJzRgQDbPkkKau2i9PdHKbYDplEaJV0VgKmra8FShFy6xpKeSsdmeehBNZfkvQeTUGJy13svA2EbfXZhctg1+tez1+G3al9Xm6lY2+9kMq12F5dgbXMEQShE3FjEaKmctwym2c3e3cgMqbOyh520ZJqN0
 sYQfWDih
 I7sjeBkol0oiKRCe19WpWUn3iRMfjZLPKEh/P6pHdDRKT/+mQkQIYJwno7hdOm71IQhU1wPPFy4WuRXxuV7Ahcv6/uxPr1YtJ/VwSgJibocbNvluVmr2B1zd5q3Q6ctOhYV3PhTKe7DwQktfhUVwpZntWXOyKHNlvysr7la9sUaEFKW9MI1UwULMrQh8XRuTr+URDubbeI3Mg/vipTS9vK49JswIzE0Vs+Cjd7QW7k8td3mQqwkV4f3i6kw2MDpiQeeg++rvuAafZkJC7jR0hg3TfeGk+A8cbyBrcIB70oE1LXDkmizxXjSQcqN6wty6q53dW7h/Va3mXzNZoEtE44CsH/twDHmyKIwiMPoxHfzHb6DpFTymvdmT0+mkkKX2joWR9BM+OfoXOTZHrr1dsKbbV0Qw+tr0WY5Ina5xyDbjM0cBO8fb8SsS9BaT2wbZl8jLTEhdVFUes3kKOpF8OxwyLiG7bdVv0zae5/Z/kP49GCERpIr0XrTd2+KfhVEXC6Dn8b3ebHJ26drp1MDHICRd8DIlffyFAJVgszJ6LsyNwQ9hWnRe9V0/tDd5lWJ6IxUcB+VLojgnutllAsz66M981yLLtkFmmojH3CQyGgbuzxH3wNQ2qVMdL04nH6Q6zsdM0LjAIf3TDR1FF7HU3UfAZ+UuHopdLrvWL35vzegfMLYJLd/aPTbACdvVzrbejr86G//582lcZoVYCwEzNsm5zYzfdayZN9YmmqD80zNJwNn2EXOd9By1ZGg6gOPDsj69STTq5SjulmLrhF0JrtxqqNL4LO2xz4EEVtv1pJsfjNMPJkviDbzkdWjrA+o11rqI7THdLc2ia//KhSs23DE3uW+Fb5L7M96GZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nitro_enclaves: ne_devs.lock held across 10-minute
  ne_pci_dev_disable()
--

commit 169bad56dd7a25d6a75819af9a308a73e9250536
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Time the wait for the device to turn off by the clock

This commit extends ne_pci_dev_disable() to wait up to
NE_FREE_TIMEOUT_MSECS (10 minutes) using readx_poll_timeout() instead of
counting 10 ms msleep_interruptible() steps up to
NE_DEFAULT_TIMEOUT_MSECS.

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.c
> index 6cb0b11e217ba..2ccc1bb1bf40e 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c

[ ... ]

> @@ -560,17 +560,12 @@ static void ne_pci_dev_disable(struct pci_dev *pdev)
>  	 * state is not immediately set to disabled and going through a
>  	 * transitory state of disabling.
>  	 */
> -	while (sleep_time_count < NE_DEFAULT_TIMEOUT_MSECS) {
> -		dev_disable_reply =3D ioread8(ne_pci_dev->iomem_base + NE_ENABLE);
> -		if (dev_disable_reply =3D=3D NE_ENABLE_OFF)
> -			return;
> -
> -		msleep_interruptible(sleep_time);
> -		sleep_time_count +=3D sleep_time;
> -	}
> -
> -	dev_disable_reply =3D ioread8(ne_pci_dev->iomem_base + NE_ENABLE);
> -	if (dev_disable_reply !=3D NE_ENABLE_OFF)
> +	rc =3D readx_poll_timeout(ioread8, ne_pci_dev->iomem_base + NE_ENABLE,
> +				dev_disable_reply,
> +				dev_disable_reply =3D=3D NE_ENABLE_OFF,
> +				10 * USEC_PER_MSEC,
> +				NE_FREE_TIMEOUT_MSECS * USEC_PER_MSEC);
> +	if (rc < 0)
>  		dev_err(&pdev->dev, "Error in pci dev disable cmd\n");
>  }

[Severity: Medium]
Can ne_pci_remove() and ne_pci_shutdown() release ne_devs.lock before
calling ne_pci_dev_disable()?

Both callers hold ne_devs.lock for writing across ne_pci_dev_disable(),
which now waits uninterruptibly for up to 10 minutes.  Enclave processes
woken by ne_pci_dev_detach_enclaves() that close their detached fd stall
unkillably in ne_enclave_release() -> ne_down_read_idle(&ne_devs.lock).

A concurrent ne_pci_probe() on a second device also blocks in
down_write(&ne_devs.lock) past the 120-second hung-task threshold, which
can trigger hung-task warnings or a panic.

Nothing after ne_devs.ne_pci_dev =3D NULL touches ne_devs or ne_misc_dev,
so calling up_write(&ne_devs.lock) before ne_pci_dev_disable(), as
ne_pci_probe() already does on its error path, avoids holding the lock
across the wait.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062400.gi=
t.graf@amazon.com?part=3D23

