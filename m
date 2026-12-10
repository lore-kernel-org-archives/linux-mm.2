Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0513606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 06:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ji0ovsPv
Received: by kanga.kvack.org (Postfix)
	id D3EBC6B070D; Thu, 10 Dec 2026 01:15:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D16346B070E; Thu, 10 Dec 2026 01:15:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C528E6B0710; Thu, 10 Dec 2026 01:15:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5DE676B070D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:15:54 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A7643C0677
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:15:53 +0000 (UTC)
X-FDA: 85527062586.12.4ED677F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 02F121C000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:15:51 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ji0ovsPv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796883352;
	b=vIwZYrPlEHjNKkqXx4ySemGJjwsCFXPn9lzQzhuF3htCYH/uy+D4EmIF3jd8jn3rtrfxAx
	ud+NTF5DSlSorL7SMrJYM3Lc+d9VAl33mhwu6IAcF4RBXLpwW8WNX8u1mbZoVTyks2s7/n
	brOuShl0xhPhANq53pm251wy31WlNao=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796883352;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BBSw5TJez8vd/UX/HaGrdXJiEAkPA156rQvXcs1Q7Ik=;
	b=Nz+jIuefYkoiB02RK0fLA9IGcrfjg15gL0Vz1FzqDMo5p1WDzRmhuApXpSybtTlBWRg33D
	BGNSgHu2c8TuKAm61IjJye4AQIApikX52nJe+kplWsoL9PV0QMuYkEOS4kqmazZe+ejKzk
	dwO1ylaTHBuPi5jMm2cUFqDO+02chNQ=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ji0ovsPv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 33E7841F3A;
	Thu, 10 Dec 2026 06:15:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C78941F0092B;
	Thu, 10 Dec 2026 06:15:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796883351;
	bh=BBSw5TJez8vd/UX/HaGrdXJiEAkPA156rQvXcs1Q7Ik=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ji0ovsPvZ/8AMDFV/pZq0e9UhNa4WPUtz9QvXK2b3crFxkaoxkxOkc7BfEYheISA7
	 SPYVLW+jZDNEcDKK3MsZdq4ZFo4XxucKe1jNqEG6BX0rv3JOspnj2Hcs14V3b0ZoEA
	 I1cx63+j3Rt0snmsaZeWTV+4QZ4jGuXuX8yKik9r2rRUF4XzLUWmvid9KnUfF5IPtp
	 BF9P+4Hp76nEDJy88Pile1sB5OqPk0gY6bOQmI93j8i4KspRd+pW1T0K4NSAURX41W
	 5v+i34JETVDcqEPd0pQ3SLWtlaOoMDNHSKqve7zwhTJ6c1tA9kn+QKd1Jt4rqNGTRl
	 fErIf0mFvw4wg==
Message-ID: <sashiko-outbox-260308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] rust: mm: refactor zap_vma_range() to use
 contains_range()
Reply-To: sashiko-reviews@lists.linux.dev
To: liujinlong176@163.com, aliceryhl@google.com
Cc: liam@infradead.org, linux-mm@kvack.org, liujinlong <liujinlong@kylinos.cn>, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261209061459.361239-2-liujinlong176@163.com>
References: <20261209061459.361239-1-liujinlong176@163.com>
 <20261209061459.361239-2-liujinlong176@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 06:15:50 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: dj7a3rcfh49by4amgxgwwb3u67xmoksm
X-Rspamd-Queue-Id: 02F121C000E
X-HE-Tag: 1796883351-642326
X-HE-Meta: U2FsdGVkX19luDA6yvTB/wljCAbTOaSk7uVEJVp3JKoZSj02LQzM6qWvh+/Sf4LBQkcqeKIntg7avr/lbi7eq+W4bjRmVdGCLF5YeFu36RRpJ+MbVkECS3dD6sfbL61qBYLX+O1KxfewwIpkQwxrv9KCVtLqA+6IzQl8Ee+eJJrWaNRWUgA+5WRiz57eaCUKPXnZBew8EpzBOkceXHUWfKP5brWBo4qWS8ckZCKg2iqrX6nB2EMyIkRROhtg3FOn3Hew4LKrYdXyuMM9/ohczmB/aN22//yfnSFs8SsRrdPw+dBAKqNIhDnDbn9AhyrMy8S3wdUV8kjDE76oWLp86fCu0QAXCU7JQqscR89QImTg5W/QqDGy3GcVHewgiKno/QBO1/3qsNhzJcZB2PL0dJH7DgWeccULhK/62xo7t+JEvkvKmLda0bDCuilDOVBjuJO5LT8KWDtklCpLdymrDmQ66MI+etGdtRnAXGz7USJAXJW6TJxE5hIKwRBC3IQWHQI+HtiTVv6YQSWcbUNzz+MmbSOWxpyHM+69gB/9Q1JBAgKjWsk/7XFspfOzEJUdxxTyodNr3YexWXD/Lh3hqArr52ijg9tNfAhNXAaTz/urD3qz3I2OngfMhK9dGMbo9UPoi5elif9UlwJCbTJc5SmrrT4JUjcIraEsvZmvCjv1mQoHRw1b/wPZz9CnreYUvarvbKHW5qLL9vvVm2E0u4u07kJ39g+lbCvjcK6isoXOBwsbldpcBEeaAlBLVq14qi9JeOnJ2RbsqRiHblyQuRz1g0I+BVBBQMbTWvwnLpCRWKO/JxvHNznnvzgm49/S2KYq3Zcv2cpM2q2tvxxSx8HCwRJGnGSVSlhycrVkOMkkLeuAKWAMavx0q87h8q3wtvfchHSvm0pke3uJNHIG2Imx8fuELFcXazw+fmooWp37zV+KmBEc+O6zyd9DXhB56fLiOIYGFancdsOGK/Q
 xUJQfFNs
 +9TDmV5IsQQs9Q3j+jKlQynfEEMIqXaXQmgyNcDA/mbvzClSPVLWiDRcXAABbt7UAXRM3G1VB4PNoVf6odBokEJz8mN9fEIPanQyZWMlnVGVeAJaCQoQ2OYDGA8t8wUNf/dsok5E0UEbKnBVlIXTjKLndicoa5pKXpQT0FjXSC4G/eP+r0D4+ISgMlH4w0QWiH834J4Qr8jgJvkxvGPVbZPKSzkPP/MaEiQFJNDuEWEqaAQJjOfohVRPfAut1SHWq48Y1AEjz9QyMPXtibKuJastndfenEpnIckqpmC+H7bTg5bBAQdxdV+D8GZXPJvLD+nySllqabIaSRhlp62QzBnrygHPX/Fa4HGsljBaCPzo31dr7Z6PSHy4P/qOx8+F0ievnL6HdNwi3t42R6bKW4UEonjZhfCGtMbZPubW120NxedGOwOBQU5d6N5wemOvcIeeekA6eWmyAX9f7W07ydDc7kRP8QuzniM8CaGHwZXdmXmS6GiG7vG52i7BmAQ+BoUCqdrj+6EVEUy9QqQc8qQkuiLIJ+TQcgLQM8OgjKw3D050Hi/bXECbxq17rTGcN/dE4xiWPGTNgNftQsnnmLJptjWqZUuVc0yyJJ4jw2gOCyDQDSwqmWznshEkndRw6Gw4oN+0u/zoyoG2u99MSI96Wc5fvTHSvT+ekV5jBMmS0F7MRTgHyA7hFyKebC521QcG2YxAxLGg/uCulELvcAOTNVqo7R1VBZW+y3fmjoRUMYS29GXjV49gsSXdJ+frrQS19BHuKU5xmAPb38Zfqas1w9215wnwarfATt947zS/6awEmFyDbCxc4U38qQXbW8Ecu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rust: mm: commit message contradicts diff for zap_vma_range()
--

commit e4274d7b364fdfee9cfd2840347d2f9eff03326a
Author: liujinlong <liujinlong@kylinos.cn>

rust: mm: refactor zap_vma_range() to use contains_range()

This commit replaces the inline overflow and bounds check in
VmaRef::zap_vma_range() with a call to self.contains_range().

> Open-code the overflow and range check in zap_vma_range() with the
> contains_range() helper added in the previous patch.  Drop two local
> variables and three lines of hand-rolled arithmetic in the process.

[Severity: Low]
Does this paragraph describe the change backwards?  "Open-code" means
writing logic inline rather than calling a helper, whereas this patch
replaces the open-coded check with a call to self.contains_range().

The diff also removes only two lines of arithmetic and bounds checking
rather than three; the third removed line is a safety comment update.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209061459.3612=
39-1-liujinlong176@163.com?part=3D2

