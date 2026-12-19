Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E410606A337
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bigyUDnU
Received: by kanga.kvack.org (Postfix)
	id AD6396B05DC; Sat, 19 Dec 2026 08:08:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AACBB6B05DD; Sat, 19 Dec 2026 08:08:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9ECFB6B05DE; Sat, 19 Dec 2026 08:08:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 475DC6B05DC
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:08:10 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CD3B440CA8
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:08:09 +0000 (UTC)
X-FDA: 85560760698.20.995895B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 2C88E40008
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:08:08 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bigyUDnU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685688;
	b=enURtOJZYMKj+2OdaXHvl+99vL0V/Qf7bJDSP1s8Wdbn8TOxdkaksDQnTNc89bczmTUTlE
	QOHLOJ0mc3lIPpPqe/okFILlAB61mKQ5e9WitlIv9bLOA7JRad4ne4DFUmUv6tSJ2UGq0f
	KB7ax8BB+HJukz76AUELXGq4j+A5hQA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685688;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4kQfxmlQSbNRPLt46g/oOkQZEnvI1pSHAHWwclX/xfo=;
	b=2kVKVYNVR0LwHN9v9MNQb9PvGDTb/wgyUbKoa2Vhk6sR+WFIUR+Si93/JZBA+imtfER757
	+Qw/ODwUck+5FFo+6eFQ7ZeIOPU+WVhwXJE63XVeMRYXcvdXv9Qm5eDRAmAGWDONhdRazj
	iZavOEFLW9IS7BMQ/QtaUVH0jrIAe0E=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bigyUDnU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 56AB8416EF;
	Sat, 19 Dec 2026 13:08:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB9C51F000D9;
	Sat, 19 Dec 2026 13:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685687;
	bh=4kQfxmlQSbNRPLt46g/oOkQZEnvI1pSHAHWwclX/xfo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bigyUDnUQvZCMIqksRjAURoDG81vPNJBLcUoUp+8Y/Pt5gqE94nc7GPv5OqcClv+g
	 cHG+obcyKeUIQmxIFRScpeCJv7ZnaXOlHLI9Fc0+2XTEQ0y3viDbWwfikEPaYLfU0p
	 LJl2hjZyV8CcMT41l+2rTHdIz4CS3M0vZakMEUlo3M/VosmWq7UvNKnDK1j1ekB4sz
	 osf+D319aZu59GeOdVg+uLpijrSr883zBvj6L1/EoWN9GGTiUyrNaXoirhbtg9hQKQ
	 xDurWOONsZHFc3IV4/QU8Wd7Vgio/HJbBWElOtCsAlzw0LLad7rmkJfDA4cb076cFx
	 YxqRp0VPmmJ/g==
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
Subject: Re: [PATCH RFC 51/83] pipe: don't take page faults with the pipe locked when writing
Date: Sat, 19 Dec 2026 14:07:57 +0100
Message-ID: <20261219-anspielen-gekapert-beleidigen-541526f62efe@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278600@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-51-363587629cf2@kernel.org> <sashiko-outbox-278600@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=211; i=brauner@kernel.org; h=from:subject:message-id; bh=4kQfxmlQSbNRPLt46g/oOkQZEnvI1pSHAHWwclX/xfo=; b=kA0DAAoBjrBW1T7ssS0ByyZiAGsmga7IAWN5XN70tLUhNpbWtqy05Op4bgbUA1COtjRqe2bKX 4kCMwQAAQoAHRYhBO27a3LjkS29V1IRMI6wVtU+7LEtBQJrJoGuAAoJEI6wVtU+7LEt0hYQAOfx BIf9GLHbI0+e50ERilVYIgW46L1WhU4InvjY16ZAORjeESB6f0jncIChHCAW87gmjdEQCKkf+E6 VQ/7U5QfmW+1T49bWwACcP4IdARIpg30mcNop4h2J+Lpli/owr9l8ltyTN29jD/K9AB0Yi9XySZ YpiJmQMJk6gOYIVH1hu2AzfktIuhJqMqOw4bzmDmxVRrQIsa/Bku4H6eqWN2sbA9kQVwPNk5DSn 0bxZlzHA5V6QY+d5n8FyL/XIXpES+cKXC5Fj/NWEeVbwjP2jS8PTuxH3JFfH5tCOZhvBqGg0Ow4 XR5xGOp+wpW2ieFd9aZxzB8K0HiqUoPUc/dYPLkDyYt3OgN1U1BOSbgKEqUF5dHixK1zqfGd0ed z9bjFRQLzGI35vsMf3yoLiNpdXJcG4g7bWaDqR78KuDWFTqpNdlIRjs2vwcs540TxzEz5ePYEd7 JCZUeeqipY0TuGIDI/E0MpLAXShvhNHI/Lx7AxyHaTSQ7cRv7tUExayq6TR9sYbplTd3535e7QG 04F+Jsr+HUPUq+qIKDGZeA9LY3Yqtsv6RZgEE7Y7u/LYY9xwyx31uMr/J3EvPUcD9r1/kHlGEmc tWRnbW7neLKyJRj6eVwBB0JBUP0l+9Js/Uf9nAROev93MZP+uqbPOZC5mPdJI3LrxmNtcpDSdZK huQ
 oD
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 2C88E40008
X-Stat-Signature: kmrgj1wuy1nux191eqcyq4tnye8354i4
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797685687-178248
X-HE-Meta: U2FsdGVkX1/PNtE61VTlscDCS0Zn1jXNdC5xVx5MQ6TJXJPC6SXy55rSyZQVsAE/RWkNN65NP8m5gmAtbsMPMWaJwRl+nZhO5EWdr/z/i6b1LXBEJCCWZB0tAoTVgGwDTK+1WEOlOOCIOoh9FGQAtkZnxxrFBs5UAvuMu+u47LSaogAxtVkV+3ehbeHtd1nzLT1kjuYUv5849F7MggiFk0lbNGYl1qCh8Utiwhcfpn6F0n5Xx3PCFpD55P/fywx+hDZCPlwHNJcPKaAOFwNqaCWFcNpqQrbbGl3s/3xf/HxpIycC34BhiIvegeq453Cpl3Jfw5eGpIua6JaX3wOR3oIH/jT2SCmu7kky91J/rPra03BHKZ2rp7B4u4uH0P5MgmVjUtzodgjEyve4OHRyx3R2RkHDXN4i18YmYGmb/8NFbBjSgKTwVRwk4bD3GFrREgnFUGu767BZpRy8JYWn/Fgtjs1kLglQEq6xWTUYwUrSxbe7YRlyfCmdCEqpT60SRo2QQWkyK8iFj6cCpfe0jM532XpQd5LbPhsN//2/+crwUErdFsH8WhN3tkpA3RloVRxJtH+zmu05yOQbnNyDdANOLxFL74ZjKIajwebuaT8th9AEsnHKZkG1zGC6qKjx3PRstn1SPZdfycJMknSoOljh0cKeCPuR+822QOEfwmY8Zjmmx4lzurK7i/9pUJpA3VmeRIegVcphzez/5RMIRoSPR07CqSCmlGm7/bjOL0esyqSxYOB2/g8Lx2JNJhNzwxInyyswZlV23TICElBx4p+5kUJBlyYk0IpnpYwsj0BH8vMw3wUCSUdmwFrMd9JCeEX0mH688O/Gjdh1QAJTo7nF27+pg+601QrsNtRPVpo3KgOX3fFgztKtFsuKhtsmnTZ0aO+vjGm6OBZTh+EeyyaQ6+zUJpy/aApWZ0KPYCsiaWtJzQqBc8g6MLNXbl/lBvMzntFU8s0cX+UTHm8
 HSQIAYAh
 745nwhgk8tS+bZnNitnGdeA0VpyqD3U3aFfJaDlfZAYqYCtheu6HccCY5ipbAlZU0YUmO/SUfLmuqdqxf7BG0zyzPmlu7JYnmsd91sNsTot0m+zeQP83Y9RCGXGK/fyseSj405i1/P3YrrSIbEJ48E340h89aT+mZGgeQmUtrg3Pc3M8VbheG5MbTxqSmvv1+3h245v8YhI7itIXnds6+GKGUXhWMCXOd2yCUrpy18FnB1xlm9DGjOFZphqe3fOwkdu18JGS+ZGklfZYXrOZ35l6p8AERrrCS5w9QTNF7DOwQKnvr1rmt11xaP9lKneEt4IAZUp2mIf7WTMoXbUKT2hi21Mwy6OoNffmhNV2NVYcMAq/Xc972zQvDmRLxFrx5lxCmczEXllBkDd3HRKJ0OhLGR9aB2gEXDb1iAkkBpxNTkZ27ahFcOR92rnYISdutK4Gor2Vm9JNtZHyMy2vG7qCSyYBqnLt0qI26oQ7nK7gsK9Dro74J9bpexzVGq9/HeZZI1+D740iKr4x9xQt3O7EA8VOJG3lw86w+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:57:37PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can this continue skip signal_pending() checks for the entire write?

Right, I'll check for signals there too.

