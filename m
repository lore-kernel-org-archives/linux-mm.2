Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70FDB606A336
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 12:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bjIU3IMb
Received: by kanga.kvack.org (Postfix)
	id 7F8936B05B6; Sat, 19 Dec 2026 07:54:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7CFBD6B05B7; Sat, 19 Dec 2026 07:54:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E6B16B05B9; Sat, 19 Dec 2026 07:54:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 552FA6B05B6
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 07:54:56 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CF985160A32
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 12:54:55 +0000 (UTC)
X-FDA: 85560727350.13.29BC4A0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 30F4F140006
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 12:54:54 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bjIU3IMb;
	spf=pass (imf26.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797684894;
	b=nDl0ZqgKCBalq1u0Q6o4lyBrfkvbpsSzFBAYHO5EIUxPLhRApnxVlPL/51SjlO5kLI8Ubr
	H7QcJatxrFJwx7MSuLxtdgoJ89AgWFrbVqLu7vDlpx7tFqvMAdgHp9otCptGb2eiCeUWHQ
	5Ub9Ts45KTSZov4dh50leNobS1JawPw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797684894;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Mug4mR8wdOcaUqsCItrnySe6coP6YvtNHuvoJmuFIgs=;
	b=2JZjkwoDnPX3rHwfPBY4Nza0L0Aa441pCmOl4Wh5lkWpW471N5ZlU8B0QIMr8CKXAZE6y8
	AyqB4YQlFLUiFpBZflt6iuW2QDQnGcuBTVLTbULZ0K11tHpdVhtYld6xe5n1WDFIpkSNsS
	Re0qHbjdrG8Pf6VA8XWjyoQp6N3ufj0=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bjIU3IMb;
	spf=pass (imf26.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 447CC41E71;
	Sat, 19 Dec 2026 12:54:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D38341F000D9;
	Sat, 19 Dec 2026 12:54:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797684893;
	bh=Mug4mR8wdOcaUqsCItrnySe6coP6YvtNHuvoJmuFIgs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bjIU3IMbSyVYyr290xtU3X3r81EOxCK+rByfi6GpwZVaSJKc3jJZy/yBCI2Jcp4dT
	 Wn7o8R8BcvOg7OWwgDAUovH+8akkPxMfY86GYnAr6wxbaCJxI+Fyir4MEFE/0Gw2Ry
	 TRhrBM9rtmPHTfqMU8Ls4QfK75LlBYGmgt1cFA2f1ztQB/JD5uB79ftsm2iM0YxHuy
	 hk6s/U4O0v4pt79ZpRShAO67/x5h6p1dyLDCEpnx72JiWX9X59FnnO8pgutn8+9vim
	 uLF3hrGaR6LK3W6pTidL3nwrhe4SWyr01vOuwNnETeBoPcDsUhkP85sb01mLDLny+o
	 n8EVpioPaSSTg==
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
Subject: Re: [PATCH RFC 04/83] net/smc: account for the first chunk if the second fails
Date: Sat, 19 Dec 2026 13:54:37 +0100
Message-ID: <20261219-voraus-siebdruck-erinnern-878673f5cbb4@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278538@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-4-363587629cf2@kernel.org> <sashiko-outbox-278538@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=286; i=brauner@kernel.org; h=from:subject:message-id; bh=Mug4mR8wdOcaUqsCItrnySe6coP6YvtNHuvoJmuFIgs=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJn6O7d9jChDiNNizRrxHOcUExzMNyzflKot84 WjiZlk2KY2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayZ+jgAKCRCOsFbVPuyx LYJgEADHt206igLMgaEVWOh9d5ZrC3DCrrBALL5tgX/PQiPOQwkVzXADIxbLK0kOJjSTZ3d4Ca7 SKdQGzZbMve6dccOnD+Jzj+zFTddrnRHDSKlsbErZlHuufBQnWRG0P0rtXsBf5aeCToYOfUKIXI XnqzcAu8sWAn5HhhgcsuZHHRcCehTDi5vT8GSTHwHc0DuctESNC/OEaGO8QA5PXFKbmWiO+j7RT hDeaKDQ7hVZfdLynoOGKDTx4J/c1N3Z0hwRmZtvl3Sr1Ah4XzETW5fBYyMruwl8BWiMlN2Gkit0 fK1rUmJZ3q0DMoZUYx9jcZEt0ZSbsOF7JAKuXDiPm3/okf4pwOPkhXL5RGC7hmgJK6J79gk4b5Y hPMZKsAiJL3F5lUQySwcrbb34lRwdCDzaoN3hz8LkNoBYCrgfBS/dgeyxrkbvsHoTxG8VbvIDuH k+GLRXfq/xiuJfEwC87ukhsq8nbMRIGj+Rd8eIXaSNVHpGae1jfrwY6MmophagyfpRIxxzjNHcb NN/DWbYCGmafD4hw+4Spb1cr2+t+DoGJkmVNhCP9VRn8ESIkW7Q4Z320yS+UqqkvqR5RC+uPc00 uW8lhhwq22xM2QlAtk4hFmo2eWaS/hr9IrEZJEmMhpXZ9OApJM67svhJKmV2IskmjrnbRk2QoUB jmW
 xOfGX4SO
 Xbnw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 30F4F140006
X-Rspam-User:
X-Stat-Signature: zgm177cpbxbyfuk3kcy8sc91rkygcafh
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797684894-803659
X-HE-Meta: U2FsdGVkX1+1XrlNCNPos8vRjqzULORZwJoNF0+iE0CO9Qsx+5SR0JbDbAXKYd/BFK6LAeqReOkTtpe/loo9xAhvS2YUqrRAzk2PbJjsCPyg8KqxSy9ZjgyVYJ91tt7SYAOvv5YfEovji6G+e2kbZLl9SXI7/6G3z4RzayfYGW0VS9+3D4rxda6o3w7/Kkx0dVvDQI9LMPGg280d5/4FzDOZDRCGJT2/spCJ8OOYyVTJ7Ss6hQzFS25Rs8xuPREB9mCiymN0f0OLgskkuDuySaD/mmddxF92kpev5tdQT21Eo1u0dDQrDu1NHoPA+v+s1Orf3Kezc0zvP45qrSjvyr07AnMsCtesjzjD5vnJdsyGwCCp0KGST13dJwaY5rUvpD+OEu9GXUZgMaguqRV4YJqNjMqxiibXbYtQzFAegeYjWD3azlQjlefc4FpNJjLrO+l+NEmB2JCI2Tb4hbB2JF1Edxw8xsJjak2GtgjmWvVKMAyJhq5uFsGUD/IftXIcabrQRgOrM7vPFNjDtsyAMx2/ItyjIYJSkmzE1KUIohMUYxG0q5iJD3ui3XJYCZPvfUtTk1OG/XxCaFLcNYlNLJ73LUcjzrFFeOHlupIrYDz30wCPzVoWPWu/5CJfXQ5aSJ1NlyiRFeqtnLZTjLXJ4LZ9GZrMizq/RLy8DX5Rx/46KZ0ZMtFeEu+n08+i3AZCEljFGttTF5+f3GSdeIzr9ywq1u3TJs+vClnfdo07bwST6dsgCL9LwvLAm0zCBkZAaj9L50lh3IjoWTQqE4wOlS9PdG4EB6Wh+NAeIn1OZiFcUnOLyaeFRScqZ9fEIHS7S+2zUT5IVvorY/P33Y5/4Hm6+xbQ7oo8rbRpSemiJDFByD6kaDE4KgJJWk0EX8m+wu32lHLob96+DAVCg0EThw9fQAOCAfp8smnpoN0Bahb3ETpM37RYtJOvC+/mMrLniugXMq7/ZD4eeHGZIdk
 o4y8AUMI
 ZPEjuNP74v6laTxtpRpJRXlw2ntH2MiOOZLrgK/TtyJ81ap7aTAV0Lbkgv4qABOapU5kJhMwiPWgA52z05wduBQ6znfPF0sRQ2d5iUi6XpSbuwdp26aa/bFfloaXVVJ0x5lin62pXHBC7YYjEQM0wjhodKkic3N7MyoJH0Jbc5E15tOGBZgNwmuHiotYGncfG/jf8LbmjU05W6GtFncBr/6QRGNL9nfzP8VIsLch95npfQwUK/ILjOg6zSxWsZLubQKEU8bqTFPIQ1+yxjZuTWiHCRuLlGL+T+MAzuHv4dMilb14R46CQl+BbnWRu5pI9D7IqdnTz3ESKWRBHNRhJowBehtwJNiEOVBJuJFXtcQYGkwtyKhCwNEUIA0UFFG+JpcilczEfXHn3s5TDM9k5gUQRwUQuhcmhD11MB20J34omjJl9kjRKJLRBlgiI1q3Yy6J6CaDp5s9WoP+4C/wcxAKqVHbQk/+jiozZY4ndjKEjREcps1HTRGMLmJUaSBr519v3ZxCwYaNYNTzmkKjPaS+osQsZFiQqa2cIT6zNNmPrdpJvksZjz/6ogg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:37:51PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can breaking out of only the inner loop retry memcpy_to_msg() with an
> already-advanced msg->msg_iter?

Right, a recv() has to return once the first chunk is accounted for.
Will fix.

