Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED39D606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 02:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TljnfJZc
Received: by kanga.kvack.org (Postfix)
	id 15A696B05B1; Sat, 28 Nov 2026 21:20:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 130DB6B05B2; Sat, 28 Nov 2026 21:20:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0700C6B05B3; Sat, 28 Nov 2026 21:20:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DBA596B05B1
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 21:20:34 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 265D1C0730
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 02:20:34 +0000 (UTC)
X-FDA: 85486552788.30.AD47114
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 908C040007
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 02:20:32 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TljnfJZc;
	spf=pass (imf07.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795918832;
	b=5rTAHlODJjA/Fb4JxA3vxIDPlbFqWqv1lGy3s/d1fTVLHyjcEPmT9IB4ZWEUk5SjV3BG3u
	Lka/Mw6gVk8cu/rFxqkpmRyWI7biuXkKoarAtdyykg8TirOuUtsC9qcr346Q2u3rKDdyuo
	mxgsgvzLORyS21/fsCdlzKgomS+KJSA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795918832;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZOoAox/aSc1ED3XKHuGW/I7ZjDpWtqDPzuvEWuLfrh4=;
	b=Bb8fANt1p5mAIq8Jz6gsrK0MKUYbX3cNb4lQlRwtb8INsIJq6D86+rzH41ehTMpzSg618x
	NY2tBUlzrXKeBBA1FmR/vUlXG9ENPCmNpjfqA5XeRPFj7Ek2eejcTQdol5aSam6OQsi7yd
	u3uU49TmaZSltu3SyPXD+EwCtLlXSPo=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TljnfJZc;
	spf=pass (imf07.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BEBB340526;
	Sun, 29 Nov 2026 02:20:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73B621F00897;
	Sun, 29 Nov 2026 02:20:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795918831;
	bh=ZOoAox/aSc1ED3XKHuGW/I7ZjDpWtqDPzuvEWuLfrh4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TljnfJZciUy4z6hBDXxpr5ooBz5WrybFzGH+TwE4ynHAXVpdFC8IyC/VxOH1SYCjh
	 MBEqxt4I+RsAKwqbscbZtyBaXWqpIr22BQxHtpWJ0axf+zU+dJqOADKIj1w0zqhsc+
	 ijJT1+0CFmYww8UlATynG3XsGdQMakA9sA+rY6tzqe5XUj3+O3o05mYFTmZTaxVUEI
	 jqRjJxyMExvVEpzzRWauI5b+eo3u0jrvYjW4Y7VF2JVNmceUfFeDZem0TG5omy39lC
	 WVc5OqdtZI9ht4lTqizg0BqW6ckmk4YW+NHJJvGx6rD+YyfgToA6Lw0jNh+Vz0nm7f
	 YOdx2G2zbQwmw==
From: SJ Park <sj@kernel.org>
To: Enze Li <enze.li@linux.dev>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Lian Wang <lianux.mm@gmail.com>
Subject: Re: [RFC PATCH v2 2/4] mm/damon/sysfs: use damon_sysfs_cmd_names in state_store()
Date: Sat, 28 Nov 2026 18:20:24 -0800
Message-ID: <20261129022024.159271-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <4df1f9a9-be82-4f7b-86a8-e75fcb82a27f@linux.dev>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 908C040007
X-Stat-Signature: zkmbp1gt4tsmxdk71gwu764gh1fkyqha
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795918832-402845
X-HE-Meta: U2FsdGVkX1/BP7UKfGUTX9nkkCdTqrWegfZsDEkTq5Bye5rSU2WKiCR4g2lYHi/dS0z3Bqh07tONNcerP6RgtLYlZrKG7ozhPPA8uvAYem/VZJewqxZVXhuwOuuDjBNAHukqIH4TDO4zCDrHpjhhW/a04uv63+xnHEV5ueP5g6PQQR1m8e2N73nEM3BNrCc7mQLSUDt8jUUlCC7gJTzdLCNxlDKuk4K2DbFHj0vnpqTuQuBRV6RWQniY31Jxw9iYNwvzS2DsrfD22dzcbG2Hjjlg+pWHAmOgrvx9JhW1xR/sTz7518a6pVlUuma9E/5juYcPBKxOz+TeIkDre9mIzvxmcDq1nKBRDECtGtl5aGyZGs/cqInX3EQBO0XWJC5IJRlCokMn43F0cKMulKVeU+09vLbdGIRZ5vUsdJykJnxAP/5Pm8Xy/ndfzcBs7Ka4dgHT35+OSsrdoGW1WRC4W2qiOs3lPjx+EByvI18B9CaEwyGP5LLwziKAEFT5iuMxtSTJ47O8Hn+8+zYbn6wrgzHT73v682uZ1WCdpvQIiNtzh2LNBrE/i0LqkQbkteDQZPNnpUd31SUicz1vbNifOvwVQZ1PJyi5nbaIIvYhR2QN9WawKM6wkxF4plgEKbbPdIUcinhOpkQ7GZMCjeKK6JxU3S7sXA18Ad509tBNYsq7JtB2RwFwSHGLZy+U49XjyIrPicBM95Zv5wLzZEzqwchmnWxlpVxqp/WRbOpjqeWGnULD6CNaw5JRxDFobZBBVhUUmL2nS3whIjAMfz3/m6jFbjkJWAWpBOwrf7MOkiR8tT16QntD4EKBLP8JS/EhVSZVKxzMIW9uzxZmZsFDaxreUdFVK1jYtbfO7RVuTNEKPIrPHHtcu0Ql1pH4+WsSIWI4EdNY8MpenT+Wom4iyPRjEOAmrqesQet1ScqVnzG2i6XAOrngh0FWidpz2Ounq4NhV5rQqzgYAM29zsZ
 1N25hdQw
 iod3V4pwkZZoOOuv38bp95psBmKefeJ7RgeEQCukwpAHb2vSx2bDdIiNl4SYccsh2vzwgJ2rC/gz4b8fKfF8RyyNbXKCsw2UcLOaLg/Z91KM6lj79TYPzI1NA7hFevzXlkLTCluy4/tR1Kn8FCzJLDDboHcx5MBgnGlQZV/cPQHXCzntcbJFNccHymxGdMj4mCfeesIwqQqxMzppK1TYLEiWc5tUYTBgBb+WvfxZ6OQtPJzCLMmZapALdhPw3pCrTB+Qxi4YYWdMsF0UV/578Ox+4/kESU9zqqrVNsZthB08qbanaFzu76tXmPcYU/F6yaEuhpfVNpHhdTTvZX+ol2iFWD3x42YqzJuL3DSEbM4iUrXp8xeCPC2yjVU8gxaSOnT/q2pKqXSqRxVeTOlXL2RFIgP040PxX7ExzRUZPFIFVzD8roJqOxVqg6x0wjsuKLI/IpKr/eXtwVtWgG1E42yPu3VmxDWVFvvhiaQGyvlXPujtGadmGGUeRKk3pTv2lMGFqOSOcDY+PFvSImAOY4rq1JjAIFp4WTS2s5aAZoOqJ1BOyCx9MaTThdrUi3tRpy12RW2x9LUgvzZF5CnaGy0+yDIMckM9Ks23d
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 09:05:10 +0800 Enze Li <enze.li@linux.dev> wrote:

> Hi SJ,
> 
> On 2026/11/29 06:29, SJ Park wrote:
> > Update kdamond state file write handling function to use
> > damon_sysfs_cmd_names instead of damon_sysfs_strs.
>                                  ^^^^^^^^^^^^^^^^^^^^
> One nit, the commit message here says "damon_sysfs_strs", but the
> array being replaced is actually "damon_sysfs_cmd_strs".

Good eyes!  I will fix this in the next spin.

> 
> > 
> > Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> > Signed-off-by: SJ Park <sj@kernel.org>
> 
> Reviewed-by: Enze Li <lienze@kylinos.cn>

Thank you for reviews!


Thanks,
SJ

[...]

