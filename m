Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D603606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 22:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PG6MYR3D
Received: by kanga.kvack.org (Postfix)
	id 4FC346B05B4; Tue,  8 Dec 2026 17:40:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4ACA66B05B5; Tue,  8 Dec 2026 17:40:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C3496B05B7; Tue,  8 Dec 2026 17:40:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1D4186B05B4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:40:16 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 41637A788E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:40:15 +0000 (UTC)
X-FDA: 85522285590.16.0A1B9DE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 8E91920003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:40:13 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PG6MYR3D;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796769613;
	b=8nbZfBsjgWVptAWPDXgHsQwSJ0NyzcUJ4QcFyd1V4auVhjR14YUg+XY1JlHBEETG5vRmTd
	JDGPNVuCscP55/gJZcNhFvw33DqeJQ+Sn9wPYWbHGkv6SIKzJo0y/7c8XtRgLVSm+X6zgM
	lbYvHD/mLhHPhYEq8JuUCjsPtZUwhOw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796769613;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JJanO+dl6K5RwAq0xoV/8Azk5727xIM1MrZClKuhaQA=;
	b=t5IkxPn+va9NOBto31Za+ZLPMU1nn2SWx8gvbh+u1e89DK/tGYR0TDL60+M2Z4Fwwl8X2V
	iTTG47hleO41F6jdHeTkd26AJwFNTFfVe4W2gwlcAX6eTvzebahHSg1sipe7CjwYZNDl1y
	FbldmZw/SCmJsJOGltTBz4vZJVqqCaw=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PG6MYR3D;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A3EB2430C0;
	Tue,  8 Dec 2026 22:40:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 190021F00936;
	Tue,  8 Dec 2026 22:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796769612;
	bh=JJanO+dl6K5RwAq0xoV/8Azk5727xIM1MrZClKuhaQA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PG6MYR3DSGxaYV+ZkeRR4PPGi/VxEuACRndUOy8yvLeq9u0kNNtPJzjBbUTVDp8jl
	 OTySWNiUVr+/BrxpolaZhVGAjCoz8Ct0nlJ1x4qYAmMijLtTmMaza18goz1lJFcm/5
	 urVjfn0FXamEVIo4+VSit7tTva4/mhgPAZqkH+cSg4z9grmfTUKVtDdu36HEPSqwza
	 bzDDcn3ow3c4wPXXAM7Hkq62FR4VZ7jZB27tAfq7wkY7cJmT1VV3624HK2r9IrAc+U
	 viQzzMbxhO0CrPvMo9ZFX1/Sn3iZUJM17xJaiKuDXVVI8bKO51So2hxAfLHV7wAVvW
	 iotcbYaxPioqw==
Date: Tue, 8 Dec 2026 22:40:10 +0000
From: Harry Yoo <harry@kernel.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Nhat Pham <nphamcs@gmail.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] mm: zswap: Add folio_memcg_zswap_writeback_enabled()
Message-ID: <axiHINAQY_7wYyiz@thinkstation>
References: <20261208222554.1468689-1-yosry@kernel.org>
 <20261208222554.1468689-2-yosry@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208222554.1468689-2-yosry@kernel.org>
X-Stat-Signature: huyn3eg9wrj1ape63scr487mttprdnrb
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8E91920003
X-HE-Tag: 1796769613-735013
X-HE-Meta: U2FsdGVkX18iQD2u8gm3SE3Pzvv82bb8AcusZ4zLPg76KjEtZ3EIsXYBDri/d5q+M5eqHtwWSuG221i9ocIzcOqHmVTiGaxxUStqpScvUdtDzdI13TEpDaUQpumKE74qYQWTAfbAnvfluvzOl4x0kqH6K03wmMr5fBDvtihjMANPwp65nNOzeMGiteFA1IrkGtIes6agvmXbmEb73L6vkVMtS0U/qAlFhn04kWdoBMVAWaF2hSeh7CH5s3BP769LsyVoY0wc328SoAgri489c+7rfUlKUTsADLy6a+A56M9ldX0GIrbqS0BRZV3G0MwEVEpdcWmitR5zuDdiCMk099ja/wOZKNismmXUXq+qSC+9zLkrHZWcjYKFEwx9Ku3sqUz8vCx4ELxPPwq3NWQufof2bxqVWH7zkBDfCjjPrdeCZ755hmIxX7SrsYXErS63F1Nq4YUbfrTDfxVGC8Q/iMUS3p/QbioLDRYQLC8kGX6OPnR28o8YMOF3wDq2/9YP0rrZLXddunoWhWxhAxEbOyaESmCuDywH7L3LMDk5A5kIZtmhsREhLImToCLL+r3sAStW0JdmBhlESAa2EUZCPPCHW36+xjG3xT8EvmkveyShbMjxkINHKiXhjSXYDYumecfeZtGNunmzDJ5QGyA5p0iR25mqJGtyxpu5Yufj6RFhhEaIvYGany/WeXVIQwMmFzLJamxKotICz/5swlesGeMW2wnZFByvlO9rfVCp5UOdkWYnGSBIrtm8jzBfE+Gn02VTvWwDSXRa4hxkevmI1Xl2vzFkEEaGfg/hL+oFILyiAOGUhHxpuZOZlKlUcitzhaN6ZtzEg9j3/15Jwed+hXghnZWCdUg8JIJuBVU6+hAURfXcKKOC1Hx2yTe9d/z/EcOgzG0kmIH37UG/QRAHC0E2dn6NPqC1kYz6/XefIWGNSmL2bLf9jYrVPY6h3ADVx8KaDSANJsCwbL6OY09
 DueCfEy0
 YTE4k0ENHi9ssPqOBeKGRqhsjbizZzBL88W4HduEGGOuCLDDOx6e9PdGh4REvtm/YcpSiKZGZB80cIzCUG1H8C5AcaxQbxsAXQN+naaf7MXnPpIDf8W2rM6M0Rv9kYrZX30jitU9/x67PGlt2UlCREAcKh9oljVhFsp559ksjwFA3k94wavz2sjGz5Bkv0r1qKq7wOX3tcw2122RMiT1qCpT6A5lMNw6pwjYn/xVq5Gu9vvNUJ07N+86Eg/LE8mO3hG/YTMjQgo3dqdC6N9B910GQR6LQIBo0B5ZsOz5hjtmew6yKbSbzx8metUJzmWnwvipj839E2UsyHOb8Iz9Pue2ocN9TOK8j7L60Bs5ucsgYT/8iXbe5bAGV/3PaPIQoHoL/kkrpJ1lOq+gx9SaeP0TtmTPKrn7bc1TOevE+SWPxMHNCDIdbKIaWzW2ed8ykeyb3nrSAEwxyNoyGbwh05eoANsSq9602VbhWtQStpvjSVrhscxQ/47d+lfovEWBhL7uHL49qxajuT5Y8Vu/39a4MpuCWPJYYxRWH64Ge70peBNJaOgHZpFvycN7gtqfXjM9D
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 10:25:54PM +0000, Yosry Ahmed wrote:
> A couple of callers of memcg_zswap_writeback_enabled() hold the RCU read
> lock only across the call just to pass in folio_memcg() safely, which
> leads to annoying to read error paths.
> 
> Add a folio_*() helper that takes in a folio and takes care of holding
> the RCU read lock.
> 
> No functional change intended.
> 
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon

