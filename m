Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CDDC9606A68A
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMMcX3bl
Received: by kanga.kvack.org (Postfix)
	id E54CB6B05B1; Mon,  7 Dec 2026 14:14:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E04186B05BD; Mon,  7 Dec 2026 14:14:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D1A4A6B05C0; Mon,  7 Dec 2026 14:14:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A6A4A6B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:14:11 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7FAD6160A11
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:14:10 +0000 (UTC)
X-FDA: 85518137460.03.0CAEEDA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id D68EE40014
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:14:08 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OMMcX3bl;
	spf=pass (imf04.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796670849;
	b=uz+x9Vep+0x3XzDHZp1uXqV72jONmTexBtIESHLktWsQY7CjpeUsD1nvLEYeBzbP39T2gy
	ENaCzq5Tt+vSwtRmuQSofab3X+19larRrLVT8H0tKXzfw+0Jp+1R+gVIytZykNeUndCCn+
	Z7Z9kTRHam+RfY+lLEdsTJAwv5wvgUw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796670849;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tKpFgQNGDSC9pBSmZScI3Dg27fbtIVljm/g8bAitNX8=;
	b=paVD+3XR9McI3caJM1exESJlgcfkZF5NEO4M5dlx0kbA/mOZYBYHP+4TaXmCxRXryXy3CM
	odtLcU5mGgE5sWApSdIyRBFXguACo+NZBp9hVAXkHbANpPOqeTvzHqWcJsqyXtZgucnPCX
	uUWjmbRdiPet93yJ4yEjBO7tEGuuMYE=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OMMcX3bl;
	spf=pass (imf04.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 50390623DB;
	Mon,  7 Dec 2026 19:14:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F2371F00A17;
	Mon,  7 Dec 2026 19:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670848;
	bh=tKpFgQNGDSC9pBSmZScI3Dg27fbtIVljm/g8bAitNX8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OMMcX3blqtBhbZAguZBmGpvV386PcKeC4+w2ef69SvSUEfR1lbcMCYRRHl1uEvtOt
	 iKlxhCDBcEHuaIPsabaWAtpvadCT3p1iwEOkXJh5GNpRMo7fyUJ26mP7/AyYJLPHSy
	 7qpH0RkndD+oeZ9r029mvp6DSgxG6dfX8shXgUecZKtgnU33KNSTLX1hXOwK0ebZEs
	 5YX9dMSYDeL52LGctzSp0WG+HVzI66u5Doh/DkTv7Wf08hVHbijZehUpXuLja+N1z7
	 3J3I0v7RMBPCp4ydRjenU1mCZ9TMiL6VBOM3kFvrzGzHqh/X9pCu2R3OoLjs+mbhmu
	 Le7t6235xzluA==
Date: Mon, 7 Dec 2026 19:14:06 +0000
From: Yosry Ahmed <yosry@kernel.org>
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
Subject: Re: [PATCH v5 5/9] mm: zswap: Store the folio's node id in the
 zswap_entry.
Message-ID: <axcFdAoJv_A1dsdj@google.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-6-kanchanapsridhar2026@gmail.com>
 <axb6gMP7W6ZCgrXS@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axb6gMP7W6ZCgrXS@google.com>
X-Stat-Signature: ijuac3qhj5gsxysp6pq5683iaxbm1xs5
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D68EE40014
X-Rspamd-Server: rspam01
X-HE-Tag: 1796670848-456295
X-HE-Meta: U2FsdGVkX1+ikCwHSvfmb1/G84Iznzrf+/NxlfpPzAvhEq0vXbMsOkDYldGozVZTNK+1tYFtIMbSpugTaHc6VwWtby7ngjn6aD21lIJ9iFWDVUbp7HmjRMge4hr1rNs1nuCtkiEaXTjum7Kmx0VAJUvVi/6AafAsnIN5yD3XYikge+suofLmD34ia3lROHk4NF1iYbceJnmXKa87cPgmhAfe051hLlFf3xz59s11JNCSGW5My0TQCkHkYkTsV02pGIu3wUDAz3e4VTCtGrRswfY46tdrxjxHt9EeheZOvwuVrm1r884dffiN5gIyjTJjfpOvaRNvkGf7/PHv/hE95LW5LGbZbuf75jrIcofizgngJXpV6JB9/ULk6ce+HNmj3T8w1AiIJQ5m95S+dxVqb40UrbbghB11+prgX2IcJeh0CSUPF6aEz9xgv6HYvkfznloQb41I62ykMR+Pu8PA5+nNFGMOH9/x6C8bHhsR/c6Mbr/pXKiRyoVk+Y9FEHEJatALQFBxZLxxwZcSCoOd+yQ3p1+/qaSu/gPtQv/ZcPqAPrxpuVWQbPfh/c+0DA3hT8Bg8xCdlrm1V25pPyRSTgZ0JA4/YnIQ661Bw0fh7mg/vybwCBkeJEHk/Cu3yWmtzv+VS+kJsvsKGRUB8rmwguixClckNhqJev/6VZUc8otRXC3m0UPX5pXi8TZmrIVl1UWBBZxL4WsmYas6lQG3jLBWePPJj2wY5Cpr8qTeI47pYek+z4i9OUyL4Do2xkomOVyPlOCUukyWjlyyIPyHoRpyjnoczxkGtn3v9Fztnl5gXGWrA7Qty2O36nKi+qzcbzoj9q92TOQKT1YNhrOv44iSe4SjJuJ4F42mCPU3dPxf9J4csTi/m/7XnGWwKU7qVrkqSvNtEPeTdLXT24pOpLLPTLtYy8R8GUpHxSU7NKjNBMFBOl7FuKyTnGyzi3GeKb1EqlIQsgYudolMOTV
 5mthJ7Mu
 oVgHHggVwEKTvqgjwyij2Ii9tJQoy3fXD/wRFN8IDHzc5diXB3cO6bE9cuHTQZPGL/NJ3NI7rK1gvl9mS+8CyMJZRT32r78SkgO5F0OC0X2+pCr8O5lYag36SBfClKzFVVRKd1XGyfCXjjhy1pe4+AYjbRUNXbI/MhbgJEtl1OCXiKEI++LGEnXLb3RzxjsCBauKKpHsdeAEJ0ImobzeFGZYiCj82ghw3RFtSD5M1ZjRfU+CDjrl8fkGrJs8PM1+G68FHN9XSaIybmiWWulLuf67HWfdJdeIhpUl63ekfcK0QvGdUfUsol6E8SORj1VLt47Q+eyq4Dqy/IRkMpWraE3dh8rvHi/hA87U5qdRFUtu0un/z81byb/IlMrao3vHr8/eWoO9nWediqsyTcch7T8xzyxSUr1N1/sQI0ciCKNUK63QyHPaopOC5d0ASZkAlI7DxNzmUfzeyNEZfnw/fcnRCby6Nc9vIMUn7g99yBSyiKkotALBUwqgpKsR6z8l5wvC7YVnLZwA/ERvKzaGni/dTcUvWPYGhZ6Ouw8aRTyn/Eu//FbT3YOdpcg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 06:29:15PM +0000, Yosry Ahmed wrote:
> On Mon, Nov 30, 2026 at 09:37:07PM -0800, Kanchana P. Sridhar wrote:
> 
> Please drop the '.' at the end of the subject.

This applies to other patches as well.

