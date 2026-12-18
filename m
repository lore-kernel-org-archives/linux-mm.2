Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 676C8606A334
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DK9sZrPp
Received: by kanga.kvack.org (Postfix)
	id 1C4196B0624; Fri, 18 Dec 2026 14:37:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 175026B0625; Fri, 18 Dec 2026 14:37:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B1636B0626; Fri, 18 Dec 2026 14:37:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7EE996B0624
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:37:57 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BD8C380974
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:37:56 +0000 (UTC)
X-FDA: 85558114152.27.EA12414
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 1BF8A4000A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:37:54 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DK9sZrPp;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797622675;
	b=lUbDkloKXu6NkAZRkFMsoxoit1py8Nh0MT6/IN6E/KC0IgNuMXwwRx8hczTxT3XAh6sEvu
	lwhzzxoC67AAyqGr6jNwA+FcJm92y/3mFzRyg/svTlGQj32fxR7HrqX8WdcLjXoodHdM4p
	qlReL6hUAbYhN5TmEOvwmvobhJcKQio=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797622675;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rilPBl4JfSy+pGtTAKNXb4z3Qe/DUOEu2fH5mKdFggA=;
	b=LEEYGWw6nNN6Bu75DOx7PErZGRaalaOQDPdg2+JGYoEJayLc8LPqB8kO4iXgKaDa7Z/VW1
	7RIMaz5ZpPx3Gf2vZk6ANNg67otC9+nL3lpDKtm8YHWpOreJcnvDs3RLY+izjso8RdB5OV
	GVeOJlwhZArzzYWgLP4IPN3QX/l90NY=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DK9sZrPp;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A2D9C60A78;
	Fri, 18 Dec 2026 19:37:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EFDD1F000D9;
	Fri, 18 Dec 2026 19:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622674;
	bh=rilPBl4JfSy+pGtTAKNXb4z3Qe/DUOEu2fH5mKdFggA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DK9sZrPps9cesUDqNYgQwrEniPWBKSA6KT9CuGxT86RYDafxcWpG5wimJxkNhw96Q
	 XNGG+xoRzZUjyVMhq0DV6Kj+zLpg8TSpXZDdL9tl/LmMWpdrkiCz4+w7kT9bTL+ysz
	 fb2msPRPblkBOyrflfVu7HDB2KolWnxPVMVfbIsAP3kZ+nxxd3ubqh/RoIB3vilAQ/
	 Zh2bBCx9sBHc0D6JpHxAUqHdLTGyPnQsd1fU5/hg4za8CM47AH5ZGja9JsAKdm17Qo
	 8/g3F4luQ67yTcN74jCh2MYoPU74m6U3tZ9ZArJCVQH7MQhgJUVtI4ViKaZJ3wMAut
	 8YyJYh5sQfTGA==
Message-ID: <sashiko-outbox-278538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 04/83] net/smc: account for the first chunk if the
 second fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Linus Torvalds" <torvalds@linux-foundation.org>, "Jeff Layton" <jlayton@kernel.org>, "Chris
 Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, "David
 Hildenbrand" <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, virtualization@lists.linux.dev, bpf@vger.kernel.org, linux-mm@kvack.org, "Jens
 Axboe" <axboe@kernel.dk>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-4-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-4-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:37:51 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1BF8A4000A
X-Rspam-User:
X-Stat-Signature: pmheo18spdgiggfxxexxbor7mfwhic43
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797622674-776793
X-HE-Meta: U2FsdGVkX1/F99QhNgBEWr/MHGw2AgwnJz4G/NCqAoholdjag27YK92rWvPANjWapDo0v8CSoiDUiiZcB81Udz7s5msf1E5cGM32OlNn5sx6dZmJh1PlA+qmmVmrqzjICHYJrXV6u7ehzKA3vWDERNGA3s3qUUar4tmfChfSF+h8XVeEpCAWGuTiKf5uO45lC0UHNfJCZcpINq6+XPVzdzcJyzuzJ5Qf/75tDc6HSOPL4+TsbTMyxkACPEfhd0sG/mWyuIgsZq5h1ITtgezvBWCPf8Z8X9+tyvJYkC/wqzgwyen42FkKDUtggfPLHQmytv525cjfZ+jocuoal/SCoiRtUJAwaSKp5UAV0AZS0XstWERLUUbOXxCKl8sIC90E7rwJugHUCTVtpM6LF/98RkEsH17YJ/2Q5y9wn/7ZybJTfGefIUF43C55v3FHwqK+Vb5VotRg7Lk6Rca7BfePiJ+iq0XzhdXwZmbDUOOAmCVobDD4/JhmRvw/O0UaPQiLSsg47eI6Q/ggtTPkWp8jgWmr+a8yx9/wOOOs+fF755IU/kLYRoQv7o6GZL88U+6Ua5+EOj1xwyPbk1pYu5cd9zcwgXfd2jYpAuKRjHWvsP++h3sTeMq+l/qJ+PcxFD2dfvOJHJflt6wTkLJCb5hr20wnWEAFvUWfTRq++Wu5+PvvJBUrelG3HNEY9xLTu+0CP0j19S/CdswNtb6UgSbbavLFTiG+wrJnF9h3EFj5kvxsiqW7jGBon75FMIk6o8A/Ar7EzY/czt7YwwXm+0WkQHvn/DaPX+xtX2QqAMl6kB+Lz69PKSEGytTc4oZgmqaI9/GZ7O542JZlDtd9EmWn8ldSArJ01b37OQpu6k1LzHZj/N5/+oB3vGtDGQpjz2vAu824tqDlgIX1oY2PUQwAvXEeh73j5qyf5FiqPZU6cSMpbxsACXrcB4rwjkCJ67/p9w7TCdZ9YRFqE+invIn
 kXrdTP5A
 1E6e5MwSpickHGF+tjaQugFUkpnimGF9WaHF8QsPKUYExBEGJnY3wywUgjXKrqRtgDBalsrhyCnAG8VZKIo+9rkS9VH2QBgCnvWV398N8NW2RHTeAbNvwdOk2EtDOocOVU9tspeNmNQzDDFU/9JbWWNKcYjKTDqXpZbTI6CwVWhWBdCQvDTOVMMIBvhiNHAJU+nhXKkts0iccu0gufw/u0KSXAsorhQGgHF/O29BbwTjB1Bx62QcC6aMgqS0hjrhf+HTU1tbO1Eq/47qI8SPQt71yZiZFjj3juD6tTL+9sC1GBq5Sy2ugbPpCHHjohglG4fnEsClcYyDDmEvlcxY9RetxQqzMz/lp1MdDgourJ6JGac+qnFJcPdx0+xXoUUbDy8CoiCFuG8kS6mj3RQtI5KK6Rz37PGbPB6fCP2EYJhuju3LySO0ncCaKe4fCgw7VMz02TxJ6YPi/DAHV6sQLB5oILwl1X4oVJoJ/tE7xIbWHA2Gncn8+9NGYb0+u3niVXc1pSlICKypCRqvc3pgbAXMb9WsQaLUZIF4tHErEuNgD3pou9r/vKv00sHT6AvORpcUCHKMt+jVRtRgYGotf86J9TgVPIrAslbUZs1j77dAB263N27EKiWTQTJhbbXld85ViRId9FhvcO8AIAhBeOyibvAEt+2CSxE6MI6kg79x+MzZp+ujdqciE8QsCxXrZuO+2lsZPuIn5LSo+oHDcd0gSk/g5o3XcmsYQHW0FoD12JEtUcGAwFwJaKDYz5qYrbwYyPIHDUkrhKVzfUW3MtZaV/C0FeXZdfTWzHuaRJvoBYzA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/smc: smc_rx_recvmsg() retries memcpy_to_msg() on advanced
  msg_iter
--

commit 13f7340526ac9fee68f34205546ceffbab63e21e
Author: Christian Brauner <brauner@kernel.org>

net/smc: account for the first chunk if the second fails

When smc_rx_recvmsg() fails on the second chunk of wrapped receive-buffer
data, this commit reduces copylen by the failed chunk and breaks out of the
inner loop so bytes_to_rcv and the consumer cursor account for the first
chunk.

> diff --git a/net/smc/smc_rx.c b/net/smc/smc_rx.c
> index 4fc91a42f9730..55cb224b9058b 100644
> --- a/net/smc/smc_rx.c
> +++ b/net/smc/smc_rx.c
> @@ -527,6 +527,14 @@ int smc_rx_recvmsg(struct smc_sock *smc, struct msgh=
dr *msg,
>  							smc);
>  				}
>  				if (rc < 0) {
> +					if (chunk) {
> +						/*
> +						 * read_done counts the first
> +						 * chunk so consume it
> +						 */
> +						copylen -=3D chunk_len;
> +						break;
> +					}
>  					if (!read_done)
>  						read_done =3D -EFAULT;
>  					goto out;

[Severity: Medium]
Can breaking out of only the inner loop retry memcpy_to_msg() with an
already-advanced msg->msg_iter?

When read_done < target (for example under MSG_WAITALL or SO_RCVLOWAT larger
than the first chunk), the outer do-while loop continues after updating
bytes_to_rcv and local_tx_ctrl.cons, and re-runs memcpy_to_msg() for the
second chunk starting from offset 0.

memcpy_to_msg() calls copy_to_iter(), which advances msg->msg_iter by any
partial bytes copied before faulting without rewinding it on -EFAULT, while
read_done, read_remaining, and the consumer cursor stay behind.

If the faulting page becomes writable before the retry, those partial bytes
are duplicated into the user buffer, shifting subsequent stream data and
desynchronizing read_remaining from msg->msg_iter.count.  Even on a
permanent fault, the retry re-runs smc_rmb_sync_sg_for_cpu() and faults aga=
in.

Exiting to out after updating bytes_to_rcv, the consumer cursor, and the
tracepoint when rc < 0 would avoid reusing the advanced iterator.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D4

