Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B3D2606A684
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 12:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETydKzdd
Received: by kanga.kvack.org (Postfix)
	id 819FD6B05B5; Mon, 30 Nov 2026 07:32:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7CAA76B05B6; Mon, 30 Nov 2026 07:32:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B9586B05BF; Mon, 30 Nov 2026 07:32:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 509516B05B5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:32:34 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D837E1609CC
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:32:33 +0000 (UTC)
X-FDA: 85491723786.10.941463B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 35E68C000D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:32:32 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ETydKzdd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796041952;
	b=pCrBKxG1mqDpTQi1Leqa3t5EYaicuq5SPDATkuvJDsAXgHWid68qN15DRwb8/aCB5DlHEU
	ZfHf0Ztvx+m3XjCBcrfmN4YYkjVXBU8p9PovYyIMxHvpwdQmqAuChpyVQtDUCak0+W+26e
	ZduAXsCuGk+ci91xx10LIFWlO6KRQfE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796041952;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TONCLkMqekS3ibBagociSARlTfiTTImcepffGh/bfCg=;
	b=KEg6rueRV8fgTV649tcYfH+D/c7ycCBWkFg36JiGzxbwpLgd2f1wRyfMcJSXNPboHNZC7w
	2Lr1IqmiYMAwsED1pOiSXE6qxC2zd9EhotnAFHRDj/RU7nW0bDQiljHUeLBFAerpdoEJHG
	JYaxbfLxtd8xWAd7NIUTCk9y1bsBSQA=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ETydKzdd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7CA4240165;
	Mon, 30 Nov 2026 12:32:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 966011F00896;
	Mon, 30 Nov 2026 12:32:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041950;
	bh=TONCLkMqekS3ibBagociSARlTfiTTImcepffGh/bfCg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ETydKzdd1ZobI++uUJ+CRB+J9SMsyQMwsxwcFVfXrmSXUKV574AMZNQvLUsSS0Dl2
	 vwcQxza7G05yeI7MO7ZLYqB34uLqhNttI97FgalO2Z1XId1RRQXpTCl8X8RCYGlIdq
	 3fo9Bv+z1TLZgcun0rlpEUFXQEFzUkmB+XPbQzeUi38v74Rh9fStDpbm6th/kV2wb4
	 1R9VqTQV7wMjj4e1yA+vzhHJSp9bEZ3cmK730v2tu4HtrNElZ/evaWt825/LoNqmzl
	 kMz+wvKt0J2JVVjSAGh8GVAvL8mr80/1weoM++Hc+NHj3SPd5lfjITIEML9Ptp1n0h
	 fKr8KQZ1EhbLg==
From: David Hildenbrand <david@kernel.org>
To: Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org, 
 TAKANO Mitsuhiro <takano32@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Dan Williams <djbw@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 linux-mm@kvack.org, linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261127201428.293257-1-takano32@gmail.com>
References: <20261127201428.293257-1-takano32@gmail.com>
Subject: Re: [PATCH v3] docs: Name the memory hotplug online type configs
 that exist
Message-Id: <179604194730.6897.7628449729486143673.b4-ty@b4>
Date: Mon, 30 Nov 2026 13:32:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Rspamd-Queue-Id: 35E68C000D
X-Stat-Signature: ur3xgwatd9emwyiezdm6aeyxxhf6d9zr
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796041952-60584
X-HE-Meta: U2FsdGVkX1+tP7RwLrZ33A9jNa6S1dHzD6TIaWsrnFJRP2BJcF/Jd8jlcbZgDxpU2AA/yJ15FgLyh3R9nCp57veaDDjkAmL/Sa/RzU08Rw1rPBtI9flzbPmOdSgNTiNLufqiNEHleWNiBdEXGUyCDa8TmEAFt3jn/4iXcT17aUdlWtMzYYdN1JTxqbx+pprYceR9AmeI4r/XMrgkW4MW2/o/5QZ0z5rHId3aEO4ORaxz36dAY30PFUjzE2uELupcq7IwdudYMy3taA/bWUCsJ5i7hA/EDYiiK8z4fg6WFgaIG283jk1MSO5Fx5zk9wVwLh251H161zE6Q9Ck0/bc92K8SJQBBlcLFtIWwNDtZ8s8hdjmaeblQ1GEmuijgh1UDRQSx8yDzxjhx2p4Ol+66Z1MN62k+vNMmM4M5bq9pOyvs9pA1MQylnss5ih53aNKR3bY/SfcPt5WiT09d36klmXLfsNd+DMP0o28zyAheGEpsUpiWR1pn03bYgxEbUocFo5e90VYFYuGP5Kt5wtTFuNNMciXrLqP9HMJoCc2RN6N6zi4irBqPE/7OrAC22AfxCR5qcqAEF6H6Za+W7lcbPq+mmYq+BFhlupb9pm7kahvw5p7ImlxKJGYYMUgYHNgEqXaV9QpFcTkZzMU9OPZVa5jaBjwG8ioaTN0pyhOZB2wmW4ZbGnVjzx/rpTFZalzVFmK1+ePr4HPC61znWPCayD/W3tA6bv/2uk4TyQgNNBLzLoUTmlzZ8rrjJ9FMznTjMABpcHN3PIePh4NlxNcPS7p2ods+daWcekONey99LTJgSHEprHo1g2OILN4Uxc3gqj4ICmzzaDA4qUxVURo3nBfC+YYtCoVQx5Z3E39q7xd97a4usEabdD/27ZBKVXw2xkocdzhcaro42Q1dy4Kk2KuA+inAvtpS8EXOuw+XBQoP3YO1Ph6otELuHCE49gnNKjbP6jzY3lmoLwlEMl
 IHbuSTiP
 e9t5TKlPSAnIkRmjO8l0PdF41EIf3sT7XChvgpyg2mmzIH9O23mo5UYArY0/nloHkD2bEIwjYS4qfyrrUZSViC/V9nnAJJho7LBvQRobRIo4F9BaCtoJNhsJe+Sm76GKKDWz2IrUtkRt8GP3vNf9UHHR3Fh6msHLlNaXKQyEBP1JW42GAjD/oZk9Zsa/aKj2lbMsvybU/+BEd8I3PCSZsbhxU2rbr5wlKKk3pTHlRTXrvQgbGbWq1HfIxVt35rT0LIeib0wQtmi8fnX257hiUNraQpRNQrE18Az6QpysAK20iI3v45ky5oa7Hhis9j/4/yoRV8XjvHyy/U6f3vCCfU3SOjvTLfsUS/VGjgMPw2rZA2yiAxqVQR6n0tc4D8lLrxsxZEWtFnQefSXkE4psUaruvYpfSzUi3cSUG40CK/WEE6KLsN3QEAyLWKXpHD/irHaktiWp0Z4+VLC7uFTOz5tHtmw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 20:14:28 +0000, TAKANO Mitsuhiro wrote:
> The default online type is a Kconfig choice, so the symbols it defines are
> CONFIG_MHP_DEFAULT_ONLINE_TYPE_OFFLINE, _ONLINE_AUTO, _ONLINE_KERNEL and
> _ONLINE_MOVABLE.  There is no CONFIG_MHP_DEFAULT_ONLINE_TYPE symbol, but
> five files name one.
> 
> Where a file lists the config, name the family with a trailing _*.  Where
> it names a choice value, spell the whole symbol out: early-boot.rst gave
> the zone choices as _NORMAL and _MOVABLE, which are not suffixes, and it
> left _ONLINE_AUTO out of the list of values.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: memhp-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] docs: Name the memory hotplug online type configs that exist
      https://git.kernel.org/mm/core/c/4d77b7e1

-- 
Cheers,

David


