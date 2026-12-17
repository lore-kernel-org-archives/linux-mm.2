Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1CE1606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 16:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHLZfY2D
Received: by kanga.kvack.org (Postfix)
	id 33FC76B05B7; Thu, 17 Dec 2026 11:19:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 316816B05B8; Thu, 17 Dec 2026 11:19:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 22D996B05B9; Thu, 17 Dec 2026 11:19:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EF8D66B05B7
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:19:39 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 75CF11C2784
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:19:39 +0000 (UTC)
X-FDA: 85553985678.26.0D4709E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 9E6931C001B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:19:37 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XHLZfY2D;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797524377;
	b=2TGnZ56oz0Yqn4o6fqpE2bRNMVvUBwfCjwEknAT7zdagxZAdvxlYPdRHQDFTRpJQrpHEGN
	Q9rHIVeDXHIO7NQUZnh6s+xZv4DuTovR6dFti9Yc83cgKRopun5fECryMQd7Loj3MdCYZl
	noafuC5Ifj2xpxM+7gICTHB8/LUdce8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797524377;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oDbv/4LqaYkAh+G/t2W03T1PjqjDZ+4G8ZxAfjf7oK0=;
	b=58mw65WxqXmcIVGKWdiK6RvVIsdK5fBd4kUklwqSbsp5IR/FASNuO7KS02wb3+peCm4Dex
	1M8brHarF287th66J6LDfgq7WheIjHnf0VjTDptNyQ9E/qoJaxsKnDasemTaFSaD7qGTIM
	E8ARXIU1VGLhdHfszM3LRWdMw2a3P2g=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XHLZfY2D;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F1706438B8;
	Thu, 17 Dec 2026 16:19:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35BC41F000D9;
	Thu, 17 Dec 2026 16:19:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524376;
	bh=oDbv/4LqaYkAh+G/t2W03T1PjqjDZ+4G8ZxAfjf7oK0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XHLZfY2DMBAPhBr3/1BWRQJvUM5JOzbK5tC+ZZvp7oXA9s+ac2XEwCxb9YJ9dGiNM
	 5R7khBiYtSSZZU/umEQRk2c/T8V02SzZfHcgob98/xZoZU7SjD/zMcWmVAnjinJvfS
	 HTlL5cbmfr0H/xND6YGB5xCHsM19zZ3+vVE2FkgqYvkVDv72NftOWS/17gbt/1VomN
	 vSOYgh7tArbSHLgTY2Id4PjyV27/zcO5h8SpqAa83WSiYvTk903+tJAbaUKsQ6x0Ps
	 EXYo/sOieiIkAB22z215KAYO7T5IaEHdFOul9HcRKcI6rv36ZNwrp7HOcFc0GYAJsh
	 B2/dHdU9X/JNA==
Message-ID: <sashiko-outbox-275640@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 4/4] devres: add kunit tests for devm_krealloc()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, "Danilo
 Krummrich" <dakr@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry
 Yoo" <harry@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Johan
 Hovold" <johan@kernel.org>, "Bartosz Golaszewski" <brgl@kernel.org>, "Andy
 Shevchenko" <andriy.shevchenko@linux.intel.com>
Cc: "Hao Li" <hao.li@linux.dev>, "Christoph Lameter" <cl@gentwo.org>, "David
 Rientjes" <rientjes@google.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, linux-mm@kvack.org
In-Reply-To: <20261216-devm-krealloc-gfp-zero-v2-4-a0d88554d3ef@oss.qualcomm.com>
References: <20261216-devm-krealloc-gfp-zero-v2-0-a0d88554d3ef@oss.qualcomm.com>
 <20261216-devm-krealloc-gfp-zero-v2-4-a0d88554d3ef@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 16:19:35 +0000
X-Stat-Signature: y5ja8x7ay4xmj4aou7jhao8itddkukmx
X-Rspam-User:
X-Rspamd-Queue-Id: 9E6931C001B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797524377-718088
X-HE-Meta: U2FsdGVkX1+66xJcPFRCKoSTbhGqNoHj7PPvJsV0XblUuKz8gkzDqU09fGgrLZ24fBTSMcfasGXps/kPi13A3SdB76VDZik+HcjN7H2u+3inFAcy8zqFdIqwIngdaIWpzExy2OvWvpuYVUHHnNeL8FIEfyggRfr+j5m99AiEveqwFESBTcmjwPys+Mq9aRpxM6Ku+eKJ4fJ+B9SLCHomqg97IJMdji/qNDKI0oHlmXxYkVOMHX1fx1mulelv78kd6wtyqdFD+sR6jGaLYWucYEjzxLySWapnKKZ2k5vMfrwertd1oFwmE3qb+UqfmJ2PWvjphDxFRdM3Y7IB8ST3MGufq3LgfYXJYBIZlC4/MM2qEa8lvB96i2m+LHRVY3XUQ6k5+ajC3ULH9RoW+XEhAJK8sWyiFqrzBNEw8/2p639a6bqodcCvn6dkzs1aXQWTu6QP9wU5RF087CO3YpiwWPBHtrowNSTvtA+ltL41g6Fh+0kc4x0vMdXNOlcZcq80mDpboNFc7rAmVWQbX1GfbX6WCDCVPyNG+QlxhnYrTKV9b9CBoccPiaPxkn+cDt8609C+2j4FCyKv98C6GHc717rnlbJFEDYKzMd2PDJZF4Nt8us2tHnSSc7guwbklm8TlnoQhZ1RDWVGy+jcSU33rdiTeUrTS9TVLFIAx+mMR8gSwofS1vQA83CAEZgtNZMmbaUInr1DyOPokmMbIEbO8z4oTweiYYfErguK5c9jUGxEppbs7LlKS29NqCCAR3bREQuPt1c75Wla8WHp4FyELxOW+mYDREHd6Bgjrn2UFgOtVBDFRkg16FUFvZyavzvIZJ6QOEUCm16MhpyQnVOCKvhK2korcYAJvx4PC9RUDxze9UkorpOeQG+aTUcKDiZq///P0knnT5cVWAsTXr9hym1W9b6XRnRvTYvGFoReyVjQl0/0zEtcck4M3htGTfIWbSiEQjc5wdluUv58C7w
 lP6wBWfS
 P6pgD2OdiWtt7VCscJRgBtxSa8/f17MIJjaimdru75wi+MPiBFh+d2eaSdG4BunHjjl8k6iHLOCVVPY7+e/Fcz4WaG+myVrx+7ktJXAONPq5Pfg64mpK/Asm+namB29lFkeR5IKReqzsKFEV1zXIh3/C7awsBBZe3MDL52RztDKmQlZDSw8zhrOX2Cf3YBY3xiCCwcW2C2uznE59821Z68FP84MseQySNfpmTgYOTZ7oQffldt0FtxdO1/l+ASnrc+sMWM4krxtSgcQ9dj1NjxlnqrqOQfB/b4sVj6uIPhk41FhAWhZ7zK7BbkXuhzZ7Xc6LNZBxPgnYu3pDFDisy9wnsGIrP+iYJpmX4LTWlxsdv9MyFAGCn1uwIRuNhKFnPoZUPLivzDcezA9HFCFM3uzl3z5AQ6xpzMMLiT0W0quKdzSuFZYHxPntSxFwvulOpw1p1AJWxidBgblf2/djg941QXNmhIgZBgfgC9efahMdVXzclIbplne2Rl0UcDGEOX7n+C6aysxhq9QVMCoE4PMDZWxOzK4/r4Mx2g/9E2YHfK78GIA9lsTorzXWcYPpvDgBKt5sE2NjbVIwfCKgfU4zkCqgZEQ3JJj0ZulMoSQaXnvjrxRQVc+8oPnEdjzsHzkFRr8a9R7otOEQdOzoK3y4b1K6Jahkvp5FY5Y9NM38HCneJdDbzcYHkBHktXKjMzNN/Wd2d4zG8UUJCy+LVWPZmKvB6vAqlDcSQP0VnxFC6a9CMB1Q/k3bi3td+yHLoLRiGQlyNZu6VKrUMx5zjmq2hR0JSLLmuUjRjxDjZLeWcKaHAvEbGhb+f24YetPUwRGy4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] devres: unlocked memcpy of node.entry in devm_krealloc() races
  with list
- [Low] devres: devres-test warning count checks fail when CONFIG_BUG is
  disabled
- [Low] devres: uninitialized pointer q read in devres-test when
  suppression fails
--

commit e8ca07298b0dd8d96a3b0140a5f256cdafda817c
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

devres: add kunit tests for devm_krealloc()

This commit adds a KUnit test suite covering devm_krealloc(), including
in-place shrinking and growing with __GFP_ZERO, moving chunks, NULL and
zero-size arguments, and rejecting unmanaged or foreign-device chunks.

> diff --git a/drivers/base/test/devres-test.c b/drivers/base/test/devres-t=
est.c
> new file mode 100644
> index 0000000000000..6a5a4d68ca94c
> --- /dev/null
> +++ b/drivers/base/test/devres-test.c
> @@ -0,0 +1,199 @@

[ ... ]

> +static void devm_krealloc_grow_move_test(struct kunit *test)
> +{
> +	struct device *dev =3D devres_test_device(test, "devres-test");
> +	u8 *p, *q;
> +	int i;
> +
> +	p =3D devm_kzalloc(dev, 16, GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, p);
> +	for (i =3D 0; i < 16; i++)
> +		p[i] =3D i;
> +
> +	q =3D devm_krealloc(dev, p, 2048, GFP_KERNEL | __GFP_ZERO);

[Severity: Low]
Can the moving path exercised here trigger a KCSAN data race on
old_dr->node.entry in devm_krealloc()?

In commit "devres: use __krealloc_node_track_caller() in devm_krealloc()",
devm_krealloc() drops dev->devres_lock while old_dr is still linked on
dev->devres_head and then passes old_dr to __krealloc_node_track_caller().
Because struct list_head entry sits at offset 0 of struct devres_node and
struct devres, __do_krealloc() copies old_dr->node.entry with an unlocked
memcpy() when moving to a larger slab:

CPU0                              CPU1
devm_krealloc()
  spin_unlock(&dev->devres_lock)
  __krealloc_node_track_caller()
    __do_krealloc()
      memcpy(ret, old_dr, ...)
        reads old_dr->node.entry  <-- data race
                                  add_dr() / devres_remove()
                                    spin_lock(&dev->devres_lock)
                                    writes old_dr->node.entry

Although devm_krealloc() overwrites new_dr->node.entry with
INIT_LIST_HEAD() before linking it, the concurrent unlocked read against
list updates on an adjacent devres entry will report a data race under
CONFIG_KCSAN.

[ ... ]

> +/* NULL pointer: equivalent of devm_kmalloc(), the result must be manage=
d. */
> +static void devm_krealloc_null_test(struct kunit *test)
> +{
> +	struct device *dev =3D devres_test_device(test, "devres-test");
> +	u8 *p, *q;
> +	int i;
> +
> +	p =3D devm_krealloc(dev, NULL, 32, GFP_KERNEL | __GFP_ZERO);
> +	KUNIT_ASSERT_NOT_NULL(test, p);
> +	for (i =3D 0; i < 32; i++)
> +		KUNIT_EXPECT_EQ(test, p[i], 0);
> +
> +	kunit_warning_suppress(test) {
> +		q =3D devm_krealloc(dev, p, 16, GFP_KERNEL);
> +		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 0);
> +	}
> +	KUNIT_EXPECT_PTR_EQ(test, q, p);
> +}

[Severity: Low]
Can q be read uninitialized here if kunit_start_suppress_warning() fails?

kunit_warning_suppress() expands to a for loop that executes zero times
when kunit_start_suppress_warning() returns NULL (for example if
kunit_kzalloc() fails, which only calls non-aborting KUNIT_FAIL()).  The
same uninitialized read of q occurs in devm_krealloc_wrong_device_test()
and devm_krealloc_unmanaged_test(), which can trigger KMSAN reports or
-Wmaybe-uninitialized warnings.  Initializing q before the block or
checking it inside the block would avoid this.

[ ... ]

> +static void devm_krealloc_wrong_device_test(struct kunit *test)
> +{
> +	struct device *dev1 =3D devres_test_device(test, "devres-test-1");
> +	struct device *dev2 =3D devres_test_device(test, "devres-test-2");
> +	u8 *p, *q;
> +	int i;
> +
> +	p =3D devm_kmalloc(dev1, 48, GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, p);
> +	memset(p, 0xff, 48);
> +
> +	kunit_warning_suppress(test) {
> +		q =3D devm_krealloc(dev2, p, 40, GFP_KERNEL | __GFP_ZERO);
> +		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
> +	}
> +	KUNIT_EXPECT_NULL(test, q);
> +
> +	kunit_warning_suppress(test) {
> +		q =3D devm_krealloc(dev2, p, 2048, GFP_KERNEL | __GFP_ZERO);
> +		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
> +	}

[Severity: Low]
Do these KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1) checks fail when
CONFIG_BUG is disabled?

CONFIG_DM_KUNIT_TEST only depends on KUNIT, which does not require
CONFIG_BUG.  With CONFIG_BUG=3Dn, WARN() expands to a no_printk() stub that
never invokes KUnit warning suppression, leaving the count at 0 and
failing both checks here as well as the one in
devm_krealloc_unmanaged_test().  Guarding these expectations with
IS_ENABLED(CONFIG_BUG) would keep the tests passing in that configuration.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-devm-kreal=
loc-gfp-zero-v2-0-a0d88554d3ef@oss.qualcomm.com?part=3D4

