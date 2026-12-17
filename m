Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30F17606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 16:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjrIH9NA
Received: by kanga.kvack.org (Postfix)
	id 16B7C6B05B6; Thu, 17 Dec 2026 11:19:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F4AB6B05B7; Thu, 17 Dec 2026 11:19:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EFDDD6B05B8; Thu, 17 Dec 2026 11:19:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C67D06B05B6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:19:38 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 408E8C0204
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:19:38 +0000 (UTC)
X-FDA: 85553985636.22.1DDB268
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 801E38000D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:19:36 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PjrIH9NA;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797524376;
	b=munw92gZtDw6QYD8EJZtnhjMvLUXLf2zAKEz8qiBH3e+z/VoGLNtSCqiDW0PWcATP82Re/
	ULIPfeIzn48FswdEfpvMAEDU/+RxzFFnnisS16w5lE1JyfIhrYLXDsy7MzYr+jC/2ENNEb
	6PNGalmIMA1BO7E3luS5+VkIMf0MlAY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797524376;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0LecEcDsIq4iIuTAfJnaOy93IcCj+I5hM8nr+aRkbAw=;
	b=ZVfKeMWCI4ZgnB6B3MnuHVoH8qPoDLDe5cZdtHTEu1WBzUlrts0oPjLN0DZ4CnfoPzXe1q
	TCMs2YfCF2o3k4/aXTnGaVSGtR8zWfK8YjCg6pbgL/Y5LJvgMMDmrtwZr7HscOrrzTN/sq
	gLJMBAL5u74dy58NzzLQhaE66Uw7Aw8=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PjrIH9NA;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D036F41401;
	Thu, 17 Dec 2026 16:19:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F24B1F000D9;
	Thu, 17 Dec 2026 16:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524375;
	bh=0LecEcDsIq4iIuTAfJnaOy93IcCj+I5hM8nr+aRkbAw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PjrIH9NAqMKDa8+rr0Z2vvCDKR+h5qkgVI0CyhARh2H3ujjb0gsJ4t5hjpCQnasOt
	 g9N4CO0TDNbP/9Grjkokqk7oM+rZiyLLVdPHzGilZ2PuAqhaP+umN16sHfgJFqO+dT
	 8xcpNUwL0AEByRkI5SWUck8Z6XOu5shxA9LMHL8gxSv5VeAutmxYYCmuyzoP5dBMv4
	 rrdLERo35A70SYeXUPm2+G4hSMN5/7CQpTWdkoDyh9qAxxE2JIwKNMLa8o6u3/C1K2
	 bCnLOkVfvOoXGRxIw/gi3uw2B32JOs3Zcci6yo0daBm8c10emh+8CQf22ZUHIbHWNh
	 wyZ9Z5W4tR48A==
Message-ID: <sashiko-outbox-275639@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 3/4] mm/slab: add a kunit test for
 __krealloc_node_track_caller()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, "Danilo
 Krummrich" <dakr@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry
 Yoo" <harry@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Johan
 Hovold" <johan@kernel.org>, "Bartosz Golaszewski" <brgl@kernel.org>, "Andy
 Shevchenko" <andriy.shevchenko@linux.intel.com>
Cc: "Hao Li" <hao.li@linux.dev>, "Christoph Lameter" <cl@gentwo.org>, "David
 Rientjes" <rientjes@google.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, linux-mm@kvack.org
In-Reply-To: <20261216-devm-krealloc-gfp-zero-v2-3-a0d88554d3ef@oss.qualcomm.com>
References: <20261216-devm-krealloc-gfp-zero-v2-0-a0d88554d3ef@oss.qualcomm.com>
 <20261216-devm-krealloc-gfp-zero-v2-3-a0d88554d3ef@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 16:19:34 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 801E38000D
X-Stat-Signature: h1r4qseotddbbtfa8qk9ebygnqwaykrp
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797524376-638361
X-HE-Meta: U2FsdGVkX18hT8OjxHgn4DZVE80cYmtmIVa0ddQc6rXMyPZ/sWvFhXtDSq2RDg/s89s11yR4FGkbYPn3dpoaZc8uWrgiHXBQLe9luBC971YG8aG9UaL9aRFy4XRes5BhHILXfUlj4K3SOOKq7nOvjCisOR4MxpGyWI94FZNe94sjb1MnIpnd1Ao6gdMChTLnU0bxG8i712rmZUrRudNki0Ve5iHy0v6KsJx9YEb9ezYpU6QauIMNHhbNCWTF+Y7GlG9wG0GiDq+29TSJpo1eyY8jL1li+TXy8AriwfStT9wq7haj/tiGW7NwKwNpme5gl4FqlMyMlXliUMgiNgvSggVgobrhCdFKbpRszTwLuVmaeq26gscc6G9bHiPrM/5mzsaxOonlKhPiQHaXmlWcmeajg9xGWr+txyHd1I6NXfuMenqehFGHmXWAhUIeWH5LsYorV6R++cLOJbpb3ogNmYorgIcjz+OQx8GDva+KmFFUK/9WHG0u4FklrqXF/ce5eKRQwWCO6ih0OJunZ8u+MDAZ/tet5eE4fIqERE9R/tgXbbf0ioDyrgdCKaLKvJ4V9kmlqQ3h+keDMhGN1bXS6ReDBdwYD1UeFMdZLy6rCDaFL+UJXQwci3IpUMLcQaf+1uZPn9OrgFw0jYWyxNB9CI+kBVIeXnx4dzCyBVi3Zldl1oB2iX/v/2w6aUo/TCiNO6gnEehUfq5ziUYG/B7v4+K8jsPaaeGWiU338v5lvWyfrxb6Xaq+fDCvRVF3yAa/YTnsatszKrfjh133ZWEBBqkA+cOmImwfsZ25EN3740F7pgZQjiVILQ41kapW4zz4AI1E8AQFrfCyHu6VYIcoeGSGB5CR2llsSoZWtpnzdX0n9uqjWdT8o1ZOus3a+b7ePbsMozb0OXkIuDYVeG/Ne133mgODGAw8O2T5BRjoO2QpaYi4PPWgdBdMuAjX9GjJ8LxtZKMOc9D1xk3z8Y5
 l7qcUjSx
 nVVCRw7O8g7FT7IAl8vZjgF58AEzoYjc+zUscqcLr/yaQLjglGeUuHGYnV/kjwIpgO4pfzz4JqUGVHaLw3lnmlPwmvU69k4phQj7Ov1QX9tDVIGgz5hxHee+vbCQXWlWZFYz0Lu7YyhZ8h5hN5R1Ir4tjcoy4cSut2x9QZG4hn5HkWNMrWnJmCA9Dpj2MQDCrlADOtq+ZalQETUugnR2EfG2Am6Bzg0W26tsbpLm5UOqb5PvunjfZoXQGSkYNAVD0Ph/PR2EOZV5IDF4OOoy5oPEfryTU0mKNYKoykZuqmixcfdRIkQHN9WBZ+s+rVRoyGzIEt+83OFhkQvUSV/meoWowbqc5MMbJ2fNuYnY5Ip5kIqRkzSlVT/KvHMWe/YYedxEz4BCCLc1iSc0kvCsLeIUm47OFoZ25GASNTebwdUkGGsPNMccNgPQzxdUO2mJirkzXmvS6xd2uThyujcmfun8B85lhjhJ+SI+ULBI0JE4ZSQpMUQNAxFW0DndaruqbKhI+wfYZ0bouAGjekR1lGGcH4thkIJViZovdcTWg65lGOAPrn1SzRUu34IU6ow+0gVus1gVUvRrjuI+OtSxpiGOaJpNEOQeUKFVZxHnvPaFjf7pz2RvEAXgws20A+mN80w4PhXXVRW5bA59tsTgda00/BMhtdr8HX679azptOhAU1Q+jP1j8JLOtNgaSs0Szyyvtb6t/gsAoIUsImZRdEDV0OxuzDNQyah1ylzeY3KsVSLbnIDcic8v7jbnCrcpy4W5LqHn3qrMLBfp16ct0dda518Tg+PrzkVCx3x06YkTBlAskgAeFAypPQdOQCUobyGyG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm/slab: tagged redzone read in
  test_krealloc_track_caller_no_free()
- [Low] mm/slab: slab object and cache leak on assert abort in
  slub_kunit
--

commit 42b264d190b2b7b4997937ed90f32e873e0f443c
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

mm/slab: add a kunit test for __krealloc_node_track_caller()

This commit exports __krealloc_node_track_caller_noprof() for KUnit and
adds a test case verifying in-place and moving reallocations without
freeing the old object.

> diff --git a/lib/tests/slub_kunit.c b/lib/tests/slub_kunit.c
> index 40427f7edf4cc..c0464fbf33f33 100644
> --- a/lib/tests/slub_kunit.c
> +++ b/lib/tests/slub_kunit.c
> @@ -324,6 +324,79 @@ static void test_krealloc_redzone_zeroing(struct kun=
it *test)
>  	kmem_cache_destroy(s);
>  }
> =20
> +static void test_krealloc_track_caller_no_free(struct kunit *test)
> +{
> +	u8 *p, *q;
> +	int i;
> +	struct kmem_cache *s =3D test_kmem_cache_create("TestSlub_krealloc_nofr=
ee", 64,
> +				SLAB_KMALLOC|SLAB_STORE_USER|SLAB_RED_ZONE|
> +				SLAB_POISON|SLAB_CONSISTENCY_CHECKS);
> +
> +	p =3D alloc_hooks(__kmalloc_cache_noprof(s, GFP_KERNEL, 48));
> +	memset(p, 0xff, 48);
> +
> +	kasan_disable_current();
> +	OPTIMIZER_HIDE_VAR(p);
> +
> +	/* Shrink: must be done in place, same rules as krealloc(). */
> +	q =3D __krealloc_node_track_caller(p, 40, GFP_KERNEL | __GFP_ZERO,
> +					 NUMA_NO_NODE);
> +	KUNIT_EXPECT_PTR_EQ(test, q, p);
> +	for (i =3D 0; i < 40; i++)
> +		KUNIT_EXPECT_EQ(test, p[i], 0xff);
> +	for (i =3D 40; i < 64; i++)
> +		KUNIT_EXPECT_EQ(test, p[i], SLUB_RED_ACTIVE);

[Severity: Low]
Will reading the redzone bytes through p trigger a hardware tag-check
fault under CONFIG_KASAN_HW_TAGS?

kasan_disable_current() is a no-op under Hardware Tag-Based KASAN, while
__kasan_krealloc() tags [48, 64) with KASAN_SLAB_REDZONE.  Reading
p[48..63] via the tagged pointer faults on arm64 MTE systems; reading
through kasan_reset_tag(p) avoids this across all KASAN modes.

[ ... ]

> +	/* Grow into a bigger 128B object: the object must be moved... */
> +	q =3D __krealloc_node_track_caller(p, 112, GFP_KERNEL | __GFP_ZERO,
> +					 NUMA_NO_NODE);
> +	KUNIT_ASSERT_NOT_NULL(test, q);

[Severity: Low]
Does this assertion leak p and the slab cache s if the 112-byte
reallocation fails?

KUNIT_ASSERT_NOT_NULL() aborts the test kthread immediately via
kthread_exit(), skipping kfree(p) and kmem_cache_destroy(s).  That
permanently leaks both and leaves TestSlub_krealloc_nofree registered in
slab_caches, causing duplicate cache-name warnings on subsequent runs.

Registering cleanup via kunit_add_action_or_reset() would ensure p and s
are freed even when an assertion aborts the test.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-devm-kreal=
loc-gfp-zero-v2-0-a0d88554d3ef@oss.qualcomm.com?part=3D3

