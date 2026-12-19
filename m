Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AAC61606A332
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJb7e0gD
Received: by kanga.kvack.org (Postfix)
	id 8D9886B05D2; Sat, 19 Dec 2026 08:07:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B0506B05D3; Sat, 19 Dec 2026 08:07:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 79F9F6B05DB; Sat, 19 Dec 2026 08:07:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 01FA56B05D2
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:07:54 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7856E160C43
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:07:54 +0000 (UTC)
X-FDA: 85560760068.23.6558A6A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id C38464000E
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:07:52 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HJb7e0gD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685672;
	b=tB0Dv9gujrtCJ0sVJgymF3sfB7NLPs9knWQ3UAhdr5v/nXRxRlFaqTH0z7KV02tro4v5ij
	7a/ah7BCOaSRL7kp7HtQX1lpva4eeMZWestbDjmttFxKN3nf/aYh6jZjFmk8qT5P3A8jS/
	WWg9RyB/aVUJQ2akprM42g41xRluK/w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685672;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JS8Q+xcySy4eXEZMiE2IzEIvIcevE5Jwf7Z9HcG4m9g=;
	b=FGwG7xjoIyNanXYPn9/JYzkXwhMtBEryGJcJq+X7KzWOHOZft9r73O6c3v3vCNlGO3VRHn
	6VmFd/j1MhDueR4EJqR5hE1fANGicztoEUckuVecqQ8UPg+KbO7HIQfuxC/i//arpX0wHC
	p6UDlXfPVMMklSBXjqNL9WFebKR0yYw=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HJb7e0gD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 44B17605ED;
	Sat, 19 Dec 2026 13:07:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 951541F000D9;
	Sat, 19 Dec 2026 13:07:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685672;
	bh=JS8Q+xcySy4eXEZMiE2IzEIvIcevE5Jwf7Z9HcG4m9g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HJb7e0gDxgNIHXLoiWTOiYHyQci53iUsfD2jgWLUtHPD4MwsRY0Vd/hTkAlJgpFcQ
	 DQvX7CH328THywj2C/zuu6xQNNlSO1CJTmPxx4cxCJCvnGw8jJlcvdYqMFz/6wz8Um
	 4vMeil8rb2YglpnYBCxEmlzqX2YVE4z5FEEEWzVJ8YtZdCxfdikkwLZis0PyfmH8PV
	 h5rh0UUTTf0Kke6ju4nPjF4Zpb+2KlP7tLlV2aRAzXaqxjkewQoHdKHCdXoKnDTpv1
	 B+gVHO4Ffz58OOgfzKPoA/pYUD04v/zygQZ01f/t1YlgiAYi7LuK8fB7BwwkCXd269
	 JWZIyjODw+0SQ==
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>,
	"Linus Torvalds" <torvalds@linux-foundation.org>,
	"Jeff Layton" <jlayton@kernel.org>,
	"Chris Mason" <mason@kernel.org>,
	"Josef Bacik" <josef@toxicpanda.com>,
	"David Hildenbrand" <david@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	"Alexander Viro" <viro@zeniv.linux.org.uk>,
	"Jan Kara" <jack@suse.cz>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	"Jens Axboe" <axboe@kernel.dk>,
	"Heiko Carstens" <hca@linux.ibm.com>,
	"Vasily Gorbik" <gor@linux.ibm.com>,
	"Alexander Gordeev" <agordeev@linux.ibm.com>,
	"Christian Borntraeger" <borntraeger@linux.ibm.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	"Eugenio Perez" <eperezma@redhat.com>
Subject: Re: [PATCH RFC 46/83] splice: don't fault with the pipe locked in vmsplice_to_user()
Date: Sat, 19 Dec 2026 14:07:42 +0100
Message-ID: <20261219-hauskatze-backpulver-enthielt-e9ab86be1275@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278581@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-46-363587629cf2@kernel.org> <sashiko-outbox-278581@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=432; i=brauner@kernel.org; h=from:subject:message-id; bh=JS8Q+xcySy4eXEZMiE2IzEIvIcevE5Jwf7Z9HcG4m9g=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoGfjR1dWMm3k/00AcsaiqeB2KU2Lcg7zHYo/ z7AncWctD+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaBnwAKCRCOsFbVPuyx LTTLD/9bzjvI0ZK2Df/tUM5SdzkpjxmGdf9bjS1o10nY/IN2Qn4G4isUgnnmIMnD3/p+LHjgE6d ukntZ6kjwtU2ik1URzDYW3kUhtpc2WgMypdn8kSJvt8sHiCBNVxUjQwLEPr7pO3iLjzyazZuCN/ zx78nrCqy8BiwfncKZvEqSAOBl6WJFDNv7a6pIx1rLK1GorY5Nz/cdaUCRb1KuSL24QmpVk1x8r 8hI3nJIpA9S2WR182PZPvOz0F7llvR7Me5MtZiWzP2/o9HtyA7LnHn6KESlN1Y1xYKAko0148Pq cV/W+IggMJMVm+sRk3uiepDjzBP/Vk/ERWXQrvK68/7Yo2/I0eMySn9hTcXkjotSLBrgTbBIigV hkgQ/w4mlBgjAi/8xR5/ZGENN3oKhpWr6B//nrZo+rtgUmIeL0c/sy5Ikb5lr50baPGM1WZ3F31 yMiK2c44Y/aOkHR7vXGEQVCQDynEbjeayU8+hOkb7NS9u4+MBLrk2KiGfJ6lcC+o+/EUvMdPgle JJdB05Tp2fcldCRFYZt3B7NdqqyvfUq579/vhxbNL4m53TixSoe/1bltscCAV8W/ufz/EQgy+xW IC6pt5CITQAf1Vjk44s67fhH6pYbSykcrO7jWw3DXZ2P3Ezc7csR9iiXJhP9WO4yk1G8lXZJ7Ud Zfp
 xmOQMAko
 VN6g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: C38464000E
X-Stat-Signature: un5m4b8739gqmz841g744fhf3c1mo9bt
X-Rspam-User:
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797685672-898169
X-HE-Meta: U2FsdGVkX1+7YfugqDsmkaWoCimxLoktSoLRhGDOP0AcczCGoz6LVKQ6/tCZaNMK9ZAk2z4QDc4Qd78ttKHRDQR/OBV6FU/kLcVvWNYl5IdB+IiENWU5IXIrc263F4MRT0GtuymV3PsZPbDxUzRQBTwQrgTNZSQWI8tTTjts8XjoXWfjn0kIUfp9CoCFr4DGK3gUUfSJlDHSCokNN5B5lk/m/z3OEq6c8C1gxGoqlTdbvfeJ6v7Cw/ExcvMsAiUM1PsOPWK7mdctPsyFfVUN7RpOsUARZJTc0Y54z+lzBTMTLKHz2epMu7cE7Qvk8yk/pCzHJsUS7kRIewbmFUMjRYNIOhSMBNunLAsq0LtYQyLr1Brdh8Cr78LflojXVUbqEVDIBLcUNWpzEtefqcLyjovzNXwRnQxrbwW3YIt162MSjWkFdF70y4NKV6L4q8YlEWvroAQE3ING0A6WvZY83scbXPo0iZbLc6qw5h0w3Zxwm2NLq1vM6BJ3X31J32KCqb7KzHXPX/xCtX2+dkG5W3nkR66AbPZ1BHDEaBI/Eofi/Rhm/b2A/BZY2X1sz7aYxl42IUbL7dC5ZfqU5kGxJ/uTbFxDnevnYy0dcHdJarWBvHFqiJvA2TNvCvD7sPRZxCoQL8ZwLVmj61Tp2ffaeNeULbk/v8CngLbwOPdHgqfCNwCCyq5AUzgy4flSurRLHfFYh0yp6HHpGGhmsT7+YuA4JT6GH5HGwt5qXsBw5ZIhne3lmVCCYvGjCiM/qu9vwAU2p0XeJyUl8Ah3dcISxpnkJJrcwjV0CaFIfUlLc/6xihsWlyJBiy0wx/jmtKzWFuo/KEumc3bbRRRzjXDGcf2QYMAfY850J5lRdDYJgLfjfpaiVXlsgSA4JaGbICweKWfaRkj4JPwB1JA7vKCAey3ARnAU2T6b7lafc2utb/4Xoet+V+2N7AN5t/TBlRFy1S9Dxh7U21OHqGVr4xj
 E0idGaVh
 MyNp3vzm6BQST3LX/mirvpXDgdL62ekY6Jk63AUKQApDrEMc35abnsgpcQslxLtfI1/6L7sY0S1JtOrs/ijrtcHa5tjhgy+TlmklGjaQU/WptflYfJSQxtJccIbphRPs31qVnli02cc9d3eVONgFao9SBsQF9niHET1vB8G+HKplhxz12ij1XqkaxV2TiNXlPgowF44NwgweWThSPY8hA/7qQ/86Bx2nibBfGadIYxspmE5F2GyqorzOjPP4e4pjXBdn7EJIRQxZE1BrtMcwhtseaPbPsQeNM3Tqj2g9fcFwZ5fvO5ZBNVZULSdW3QEVX8DPzpNhRo5A0jQercW3hS8c6jCbFDafZqQfa9NidtUTIIYN3ryHULy7CmmmXgP2a5Af2X0wBjfrvxQ+adiw5bp6ng7VgXAcxKV1u5K+KTYiAQes0zJhfn4AWBb4SDnczbirUNsVcwYQW5oJnfxULfb/sbw7NjrbmpOnbRLn11NH4hh7bDJLuxNrv8lURYo9fI+P/UwencoIZYqdf7gEFUb78BsE7TnBvMPj7Oeln5FXgNNM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:51:28PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should this call splice_unlock(pipe, sd) instead of calling
> pipe_wake_writers() directly?

Yes, I'll use splice_unlock() there.

> [Severity: Low]
> Does latching unlocked = true defeat batching for O_DIRECT pipes?

That needs vmsplice() on an O_DIRECT pipe and memory that faults. I
don't think that's worth caring about.

