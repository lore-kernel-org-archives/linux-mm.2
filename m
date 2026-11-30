Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DAC6F606A327
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 14:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNKS7upq
Received: by kanga.kvack.org (Postfix)
	id 101F56B05B1; Mon, 30 Nov 2026 09:23:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B2266B05B5; Mon, 30 Nov 2026 09:23:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F0A746B05B6; Mon, 30 Nov 2026 09:23:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CDD5E6B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:23:42 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 634791A09EB
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:23:42 +0000 (UTC)
X-FDA: 85492003884.14.BDBC764
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 9D1BE20016
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:23:40 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eNKS7upq;
	spf=pass (imf03.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796048620;
	b=cBhxvzUNqgczlEwdicOX42Su6TcGhl8fRo4rTvgT29VzyxwkHyGRv5OpbFOo8fCJI2OzzB
	95edOndVE3IkQ+taEmNURP7fwKEBQtroPRVFwdibS6msBKiQUFxpiM0DJouBW8VpGGzUXd
	kHNvr8CMWTiASr0pTz6+6TEpms3g1G4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796048620;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=c00hy2rbj3T1nGFpyb7xBRgLH+sLwGRJyt0W0TDnqdU=;
	b=f3wiXT3wjbj0AJyri1B0vpEUsxd4REiLjb/QUvs7ac95XUerFFSBSQRy8fjTkxnOzA47Fe
	fTECKqz08IpgSzb+ZQZDo5bZzjtluw0Zw2SriKRZntPoM2SwDhHzCx6jsQrpvBkJHeGckr
	/sHTuhU5QeGm2zcz8HiRIAtPwPTVgPc=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eNKS7upq;
	spf=pass (imf03.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9A58B417A7;
	Mon, 30 Nov 2026 14:23:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5674E1F00897;
	Mon, 30 Nov 2026 14:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796048619;
	bh=c00hy2rbj3T1nGFpyb7xBRgLH+sLwGRJyt0W0TDnqdU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eNKS7upqiyvN8ZQ4f0DV2DtPfGbEm+ebM7fdzUEw2zt4HscMcLwkUBHhWu9G2XhFX
	 jdEbu0rSmLBwM3lgH/p906h9kBwTdQEug3kMrcdBoswR4xfQV3/gT2qPoB4DoLFGMu
	 cHBLYl4E70iWVk+5262B2bCFqcq9hYL1rrnt6N5jx4GRNCn++mAXsg3En5EZuecJTn
	 H3ygcPEKNjITXaljQhfKBUbST6/aSBw715YJ3Pf/nKorhWGi7cxEX24cH4JglDKmIx
	 5uPjv6Cu3t2pZ/4R30X9EiQY5azCBCH/hBr4HRbyAsIjHQBZGwj7+Lw2mTXUB+sEIl
	 +KrdPoZmidFKw==
Date: Mon, 30 Nov 2026 15:23:33 +0100
From: Christian Brauner <brauner@kernel.org>
To: Amir Goldstein <amir73il@gmail.com>, linux-fsdevel@vger.kernel.org
Cc: Chris Down <chris@chrisdown.name>, 
	Miklos Szeredi <mszeredi@redhat.com>, linux-unionfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-integrity@vger.kernel.org, linux-security-module@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH v2 06/13] ima: handle errors from resolving the real inode
Message-ID: <20261130-tresor-jungtier-stabil-0d2400376d46@brauner>
References: <20261116-work-ovl-d_real-v2-0-90564c4ae347@kernel.org>
 <20261116-work-ovl-d_real-v2-6-90564c4ae347@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261116-work-ovl-d_real-v2-6-90564c4ae347@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 9D1BE20016
X-Stat-Signature: hwpqx8jpnceh5petgxe7sr37oh775h57
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796048620-890842
X-HE-Meta: U2FsdGVkX1+cWjvCM5znrTtzWGJVqgNKb0Wqw6PajIKcIg3XPZjRgCjMRBnzdl9kZS+eohsN7x/LYKX2x/WNMYU7rsN8B82SUxCRFgmdNbUuHjBPBHxAJrETDZYAt3f6OXTndHaleR9xfAM5x+Mw2/IqjwGdHz8VcNDx/eZpnLfgayozoXfMYwXMm6XM1BsvgzP57i9lUcBJ3cj9rzrsq6JAW9pzRoMNL9qyNTEcoGn2JUL4uDSsdzUbg7ZJLkgRtXVaRTk6wZbdc9BlBB9os7I1O0caovtraBjiIVPaWlUpELR9m2J15W7uqrYZ1nRUKkz/n/qwtdU2SG5XCCLSGeySaLoo0Bb7Oq6ZDWEB5a2yLUnpBowvO94UACjjmjViBfNwrhAALi/7o1WZRayWZLoWhJQVlUuZoBdopNnZ4TdtFR5nESZWczwlfgbGPExiHzPNxAXShE2ASb5M13B9vAAj3kLl/zKh+uSHnihH/707VwesX4bie4HBpCXho7KCq6UbkcrNq2pGSRX0v5NsFvQUIw7spV07pl1XPl1rwiFDv4UU+INTsUxs0UyqrJUDcqqRjaqwiKc1D+6eMMMeF8Ye6x1e+rRRgMXIMSg2svzxkR3kRf416akORrVbEr2zK33Ss0CP4tN4/43xqr+SBnGDpAp4aWb3NlZM6CVQE6SCXhIpP0mHs/6EEXqVpgYt0wwlx4/h70h9wCNMgyFfBDoQo/48A3rZ06yJMeIcfdrU2szIVDZn0U9HuDzNTPj/CCa6RBqSGkk1V9LUWIFX+MGFvkbFlBPQBq+8dEZT41ES8fbMzjJgF8yUqUx+fFlJvMLCWf9U2tfLzAAuCj5YcRWG5XD7SxPmZqidMpD8fCdH+B2qfmWQhJJ4D3HIKBI1/L17I4FI45DJ1RPVUlWBgEYymIU2eYtLt0N9exyCgUR26VQryFSRcM1rFAEZyBxPNBX3tp5w5bh+0hf2Emo
 V0Z38+0w
 snvKMXBdqu8QQhDgvbPdB8n6x9sK+7Y/Uq4MJX8tsULtcpKoyDhbfvBwmnc6AARtys7cNl4PTisYvvDh5lA1ltxft/rsTrVujOhH2VOoIAVgxuDWJM/0BVucNYZ27oc6LOuXzU9xB2FcLOBuNzmwzyQAdLdEBUxt4K7+U+EFpPCmeTtK7SK3BStP0mlCdYGYX07b2w9WA0G/GnMaxQlOyOMADespwOKJr/HvoqPCePtARPA4o6zCPKJlH0/240yS/zmmZHm4JQfp8EkEkRSsnAZpewExOMQ1oWnJkXCHQwR4q636IJs/Jt30Qo4uNUdUtLf3r/Firvoq9TAFUjm2Plgq5DzAMHMidaYzuadB6F3gR7fpOskI0e64eCgH5VGbtEKOhwGaY3Tk9WzZjdBBvQUYwIWSAQIsftczP/Gp87SpFRTeKIV1HvYFcZtOmbcq5zQqEdSp3VfT87BnipYG2N8gwgCQSJY+Ld/IwGaCp2ZDcJ9/TAoHQhM/K9y6DMhVJz9eh81t+wJ5pGWzPwGA8sE4YOg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 16, 2026 at 10:44:03AM +0100, Christian Brauner wrote:
> Currently, if overlayfs fails to resolve the data of a file it hands
> back the overlayfs inode. process_measurement() then sees
> real_inode == inode, skips the detection of changes in the backing file
> and returns the cached verdict.

Ok, Mimi asked off-list whether this is limited to overlayfs with an
fsverity backing file because she couldn't reproduce it on a simple
overlay. Answering here so it's on the list and because Mimi said that's
ok:

It's not limited to verity. ovl_d_real() can only fail for D_REAL_DATA
and only in ovl_verify_lowerdata():

(1) lazy lookup of lower data

    For example, a metacopy file whose redirect points into a data-only
    lower layer (lowerdir=...::data). If that data file can't be found
    then the lookup fails.

(2) verity=on/require

    If the data file doesn't match the digest stored in the metacopy
    file validation fails.

On a simple overlay without metacopy the lower dentry is the data. So
d_real() can't fail because nothing has to be resolved.

