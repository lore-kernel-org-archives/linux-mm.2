Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0514B606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 10:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJZ2kljD
Received: by kanga.kvack.org (Postfix)
	id 063E16B05B8; Sun, 13 Dec 2026 05:39:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F306F6B05B9; Sun, 13 Dec 2026 05:39:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E1E2E6B05BA; Sun, 13 Dec 2026 05:39:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id BFEB76B05B8
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:39:10 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 50C79C0D9C
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:39:10 +0000 (UTC)
X-FDA: 85538612460.17.395B572
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id B4A4E40006
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:39:08 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gJZ2kljD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797158348;
	b=Oj2X7LpRUSa/0Md+VRtGHH3LNwdgBUGWvjuXZcTsHmz/Q9zyQdMggdfCgsZBC+RVDqwtpt
	FMoeepy3/BZRz1MjvhFuIZc554U3BuRTWMwfhJx9ootS9GGZrl7ttHhIGd+A+3U2u3LTT9
	P8xf+T26Bxfigf+4ilvnIls5Er/IsRo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797158348;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tUnuFLlDzoIagzM8PbkY/t4Ocq+b453J43QpoSSDsYo=;
	b=VWJtCld9nobt8lQZT6oS1fdSwB9cHBj6eMQMIXXnikppanvIWc+6mUuEj1sUFIXB+1ghXM
	WWQMvFua7eADl0DM2ALM8UmlJHzW9Ngta5sNgp5z1u0JTMMfqQJjCZSQ5N91KYjgEKWUgg
	h8dkiI3o4slqfjaUGejLK+VKKlzeKn0=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gJZ2kljD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 191474352A;
	Sun, 13 Dec 2026 10:39:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 180991F01562;
	Sun, 13 Dec 2026 10:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797158348;
	bh=tUnuFLlDzoIagzM8PbkY/t4Ocq+b453J43QpoSSDsYo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gJZ2kljDplZwH4CjVAxijQ29cc1g/G7OAvmFYtahWBMtMZs71n0JGDeXzLwT6VZpz
	 oTO+i8oeZtcQiMpcjAxmnthkcNcwnPIqVbWuBpO/LQ9K7dRx+Qsh8LJRO4CbZqZKJi
	 aZCfwYRA9I1WIfHgG7LzRErzx6VihLV4c1NFMp2Pw41oo8bOeuVYByQFOQS6JH7NZT
	 YLeOTVC7Gov2Q1h0isdy4KlOm3I8csJUYyTqFt7HvVpb7SyCw2/avBxlcfqegeHXYT
	 8PDXSBcdp4I/ENhO6VOJBdrMDwxumbtf5jCCaaLanmiqL40QiIRIoZKj3vJnMnaadl
	 S2zalQl+DVR2g==
From: Mike Rapoport <rppt@kernel.org>
To: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	pratyush@kernel.org,
	liveupdate@lists.linux.dev,
	Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Subject: Re: [PATCH] MAINTAINERS: update mailing list for live update
Date: Sun, 13 Dec 2026 12:38:54 +0200
Message-ID: <179715832015.737179.8439643830619113342.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211042352.276765-1-tatashin@kernel.org>
References: <20261211042352.276765-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Stat-Signature: az8fj65bhuyp1766iy83379jf95wr8sz
X-Rspamd-Queue-Id: B4A4E40006
X-HE-Tag: 1797158348-492050
X-HE-Meta: U2FsdGVkX1/LykMs9qr4Nn8B9fa4yWEFUvNLDl+Rof4pbrdlksuQ5sU2tqF+qoN1gJBXNx2LZisL1xsu/kPn1y4cjh2E1AUV1AOJ6jIqFm6xmnNsvC1tJGXEMbd7L3IYO1hWXR8AuHeqFVqzrU8V9pmLoPBayg4vIDgIeihLOqBPbqfm4bpwS4Nsd2qm1rDFuXj5JOeuVpMZ3WEW0Uet3Wx8Qpk4tQHstr16lUum+k6OxQLpY8nwTp2G+8LYyTSR9tm9Pr65cyWQe1M5MafKrJGNIFsmKhJc3eJleqFg7JyLw0LhRDiIIMsnpziB8+CutyahXCc0AZYfqar93YlHRqLUZrIdrAoRjFgIs4GF4FH5AwXXSrJqmydHB8/yAkBeSzE8d+Xp34Kymete7jWkWcqEjIEpWuSxL1actG3GZTqKPsuTEXDNfGedq9T/FjiaTqylWmaqKLfLTLjn1IUUT+WydIwWxehBO+v82NcZx3804y3TGJA7pcwnM3ANJjb8zN1CP61sLa0xrO9CWwS2tZ0mr0Cg1CffscII9/TNa7v5XKvFqvGq6Qoqu+VvobLNB6kE3sATLFxAMynbY3k9ZmuKlyUjnuXr9HjES27YIom5G3xI0C5ybtON4GvEpyS2quK0WZ/sYZSs31g5EABvdB7uRphqkPnU/Z5gFNrXF//87LqD0gPEqHo7q7PnBQihzB5ul1nqAUmiOh25+iIF8whp5gZ8Z7u96VMD7Z20mebm/yCqQ76PhgyLCD5hg3KpIGTkMadF6XiYYShaB9YxGj1ksi8M25vIzx8TVecVLCIS7ZBHRijK7fNw3+bYwquqiTYObA555SJUOv3ErfugUKk3jqCKYTyzyrRoK+xq012FJPljjFxp2PEmwDJe1upnAcPyDgVo7jQsHW/zLnZqtNH+Dw6isQVOX1uhbObxX0stNuVtQRIiWZdzKel5xhqzvSb+XHrf8liIrMpfvur
 t0afaWy6
 7FkKKT43sjAx+OGToRgwu6d7DVZQc5zBqnx1I5qEc9VJ/alJO0cHmx/vHNkQTzz1yjaZsgv//+oY46IC585tGXoiUZ4w4qjOaImxoIZj2Bqo/DkBq0t4OU4KK9Iq6Edk8v8coHoTigGocb7f1JhXFPUarD1c4EUGNCzNaLcrGAUblgeYpOKf9IwUTNmGzOoycmmD/Q9Q50x7IIfXMsKv/FJgt+Y7t7DLENBStkCfimCtJERVuAEY0JzWsmeO0Px7qGp9b/EEXQuEYHV8NvfgRVG4KbKqAAp17jLRy1Fgfq6W64d1e3jQzeYFud91bC+PnEhyREnOW6j99l6zl5FTa60f+YyXFbO8pHDOZB6172ZBr7BCjrN2Fj5TUQr2zZDYUK8TH8E9dyFDHe9htaR9rrGffF5C1tpd8xf5nvAoAUr0iSnvrvA7hzsWKtZJsJEFESqf9UjSd4VqxU4zYbmggflZhmvEGL/atHQMqe/lNHTX4PcOqqxhwnFt0y7buNrw1VJEskce9VdZvaZ9ZFDL7KCZr2g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Thu, 10 Dec 2026 23:23:51 -0500, Pasha Tatashin wrote:
> Live Update has a new mailing list at liveupdate@lists.linux.dev.
> 
> Replace kexec@lists.infradead.org with liveupdate@lists.linux.dev in the
> MAINTAINERS entries for KEXEC HANDOVER (KHO), LIVE UPDATE, and PCI LIVE
> UPDATE.
> 
> 
> [...]

Applied to liveupdate-7.5 branch of liveupdate/linux.git tree, thanks!

[1/1] MAINTAINERS: update mailing list for live update
      commit: 8ad30ce520950c6fe544a38df7762a007ec5b5dc

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: liveupdate-7.5

--
Sincerely yours,
Mike.


