Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F934606A337
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:08:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ez30kNXV
Received: by kanga.kvack.org (Postfix)
	id 6B80D6B05E1; Sat, 19 Dec 2026 08:08:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68F876B05E3; Sat, 19 Dec 2026 08:08:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5CD786B05E4; Sat, 19 Dec 2026 08:08:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3B1656B05E1
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:08:50 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BCB2DA0C98
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:08:49 +0000 (UTC)
X-FDA: 85560762378.10.F3731B2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 1D25C2000A
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:08:47 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ez30kNXV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685728;
	b=5Tgi59KrmLKm7GDxsPCKJdZSMOSN2kmpkSOfUakTVa97skEuAIRqge497PnXKYp9UTZ5SY
	9y3DICiGmh7ZOSnwWa5suh2l8YVRTrBCKiHZER1PQUpucbsGokEoAN36lUhc0Lfw8doO8P
	k1aDP+WisdeqTJcPma+nArZ7Eq60H5U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685728;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QbhaHNgEMsn/eXU+yB/SlMbiIftbGkojmGghKWjeMo4=;
	b=dLdxfCel65JJbKLyTKkRKonHndvUApa8G6g7X5LjmwtLOhKz+6LXHhgwPVZGA/VnfxffHR
	3U0e+ybHr4H4QnVWb4EEXXN7bsHsdHgtrk5Qzkux6nOz0Vc95yGvPsp5Uh01KzYVpIjS+V
	tZiPkyx/RZjp7F0MeRfZhwg+06uD8CQ=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ez30kNXV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 73114431D7;
	Sat, 19 Dec 2026 13:08:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA21F1F000D9;
	Sat, 19 Dec 2026 13:08:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685727;
	bh=QbhaHNgEMsn/eXU+yB/SlMbiIftbGkojmGghKWjeMo4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ez30kNXV2RLHRGSaqhKsEggu24cH2fUZjt8Jv6M5TZBQteCtRB2LT3q/G7FugONak
	 lAgCixpWHYTrzceuLJk1pEVQxEp4RlEWrryt0Wp9VhoLL3X9iWbch+/TCXO8Lnr9Tq
	 E/qFy5boHc2LrgyIEAdfbIua0DtVHXPEhqErep/w38ertTi8Z3ABqilRVDbuw88CnL
	 aYa3SWA5rZBCG8Cg8OuPvjzj1xmAHhAW/a6HabFUj+kiqVRnW3xythBfDNeoHnla+2
	 ubq0+xigosn+AWQBhS8tB9/4/0WziQjsdJPAS32egilVVvEAbjS2+PTo8Mn+B+759P
	 0R08eOI1hwODA==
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
Subject: Re: [PATCH RFC 57/83] pipe: allocate the ring of F_SETPIPE_SZ without the pipe lock
Date: Sat, 19 Dec 2026 14:08:37 +0100
Message-ID: <20261219-prunk-unantastbar-entflammen-5b32c8df625f@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278582@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-57-363587629cf2@kernel.org> <sashiko-outbox-278582@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=289; i=brauner@kernel.org; h=from:subject:message-id; bh=QbhaHNgEMsn/eXU+yB/SlMbiIftbGkojmGghKWjeMo4=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoHWkdgzrtnZH50ZdupHwm3KRE/HPfGb3ejqS 3qkY/2tvQuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaB1gAKCRCOsFbVPuyx LRpnD/wJEO5hldtxGcXh2aplljgSq/gYMcnqvprex+yoSDXlW/SjZ7yfb//jpoihDiJN++NmRm0 WxAtl25Mu1+Q87lnXYySKuSdMOpEulEifoXgyqUuJgh3Y38x0mqEGTFg/xMa2evLIgk9DrpI81X vrtGufwwQs1vKmYOFcZwz/UhI+B70Hcdys6nBvbDU8HMGgHHtqlFpZsVOwLg0T4AqO2DtsC/Rm/ bwsqrerU+ld2pAyfYSUOozZ26n+Sk3p05m9+VCMke0Z2TqzFjzNH1V6XwVG4CTjdb20+bBUBGFe atSqcbKAFUf7MXKXdP5Up3/mg8BTmx06abQGLYd3FXa1wdac047nnSklcnImoaG09M8jy7+yOYf KmkA+1kusVKB4Qx3YbMCBWETC0/yZg875bXq4wXiul7+TJASFefHT7mT5cTUVEnW/K1l6lglfh1 kEAwckPPNsXojdCxZIyLicwpiWYjrVwck3GivhlLcdd99tMmoC+cPQTRhjB6OYsWQ5Td1oE+8mY P3JyfgQ9CDveTHWYzRrpc9hMer8Ief7Dwc4UIac5fgrsymHLp5QCQIAbSttspTu6lZ158/36LT3 JQiNNp3MaLZ1pdnpzNrzTDD/+vJFkUGfD5c1qU/a4jShHrZIJ/XDV24cwxlr20ICBKJg3ur9PtU Z7E
 eDAKQx7c
 3mrg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Stat-Signature: bb8epg3nwz4cusujou8parkq5oe8uz8h
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1D25C2000A
X-HE-Tag: 1797685727-745887
X-HE-Meta: U2FsdGVkX1+pTMjMITxQn1PGRvSkCFngay2atXNICMMJZ5vy2gX2BE7U6DZEAZ8VCL0epF/+TJ8Cvb1sYrlYm4gGnc6LMaClWPBUCn2X9PMMGA+dXqCWxKXe9MUJIBlHPEJSOxYsd/NiBzC2llfEvJzO02QvQX6O15/DYL9pj6G71eOVg4dDK550/v1z8Nk2mLizbhMm3/fBFk/X18s05xvzitvj7zhPe57wRk2s9c7epfkpuNJYRE1yt+9voIpv2BqIrcAdoq0m+zbaXV6HsY7wgzfteTczSb/v3RZhM1E0Tk6KkW6HxW69qurT8WR2ODODpdUKfnEutax5L5fhmbDNQhZGGH8WBSaZf19tLNqooqP8bYdwo8bdHiA+AlhPgL7WX12nkH3bF2/l2SGpZ5GzBNy561uMgrFugSh9iFnRE9NLEwZuD36C0cyrRXUL7o4QPUSeGYhR+AmoNzdspQ/e0HuI+60mJqk6TUlovff+B24+F15xr+JRpHHeZRnURLFBKM5wI/SUWyBGqQhltAoJDyn8B7DXe/aWFGA8CVn2wuislquypufFryk3YzRyWM2k3fsA0LhYg3QGokTVY255bZ3r8Q02tQ/RY1Pan8lKDplOR2F4BNXYkYFujkM5sDQlLp/nr/W/XeQ4RX315fOPL1Yd3xri7/qVmevaQbrfHJNPhA14tNfiN2vPciALxypkyjFGjW3Q0QMN2jy4HvtTB+WQwdczB7a+xHc6qop31Ov87hW8roWKGMlppuQK/mWJtD4nmBep1m7L+mLWeHyklNirMGVC1wiuATHVBZTCyGf9n4HWU+WEIZ6YGddDgHmYb2apvIsXiLwOFnbd+2Ik6z+TIH2Ino6lbT6Eu8iN38prqn5IVKTshJjGHzT6p6T7Jb71EUUh7T4yDa24CulL7TE7FuX/DM1tTN30J3Qyh/UCX9wQ+ObKDXTisFl8rU/ntIdo+b0Y51vMF8a
 cR+A5G73
 Q/upTNPLVWosmbpP8z2v3WWLMWrucCyIjkKxCpjSWbbADS1VrVw2IotBbF+aAJdWZSLBBcym8ccvfaQabIF89x8z76DgPgMtbyYS9QGEXTSjepnhG1X0gmFT2DaK3ylKkbGobR9cc00n52MaYyghG0Q1WQA+UHe5GpfEYFbrLTiteZ3VM+3Mv4pb0IhBqt+K3bZ3MYPnlh3sKHD81nm3OZwd27g4HaNYXdrbfyPFe/c/G9LZAegplOFEm+nsOy9TWJhb0xulgXcHnN56uHM5UnTbdWu8VuFZCLzntHNIm13lhAYThIp5EFZuYKicru7rfJKfWT+K9eLdi86o99TWz6+nODwn26j1Cg+foFqUVYMl7KB/PV7fSHehIjQ9dOiUQOCPR4jLzB2YlbLhielupzBS5g7oj54O9UpmlnV5z49lQIKDsFxmKv0EccoHIR0WQvZIxYpdi8IptDKTIkps3hM19IyyXTwknq0afjnmjoLF9b9JsH/mpAFAJ6PPTiy1+7skHApa6Ra/Ho9V9w6OMceREm64igz9uFKpREV83wMN6aKL0U+lBuFF7diNLxLP3BtLMByeUC7dCDjCM/troVJPyayf02H3NQTlr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:52:05PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should the !bufs early return come after the nr_slots < n + pipe->reserved
> check?

Mainline allocated the ring before it checked as well. But moving the
check up is easy enough so yes.

