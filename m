Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 418DF606A327
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 12:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A02wOMy0
Received: by kanga.kvack.org (Postfix)
	id 58C5C6B00EF; Tue, 15 Dec 2026 07:55:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5644F6B05B1; Tue, 15 Dec 2026 07:55:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 47ABC6B05B3; Tue, 15 Dec 2026 07:55:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2A2586B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:55:26 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2EAD9A0546
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:55:24 +0000 (UTC)
X-FDA: 85546213368.10.8C2270A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 7FF4840002
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:55:22 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A02wOMy0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797339322;
	b=ApoB3nQ2KweRjk5acWMbMzXo1Ih+vIcDdPAPHuFG9WYnhvjz1qGQNYGgYnWRCgTumZ4Jd2
	oQvziKzCE+kaeSwir1z43qY5w6SCyaw7kXgWqXpveC4Z8m5xQ7yflrAiWAXc/EpeiGwqxt
	m3WiD0EXTRdEGU8bdyFTvpfShsL2K6Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797339322;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mbVPKf1HobIdfHTkQQKYSRsDkTkp90FNkY6PRmUYtTg=;
	b=gg5GMigKNrQVd72Qjy4z8ACwcQ1fSm+d03G87je3dGFNxPQJ+G2iD6cRJeHxyJsVKbh0rY
	xHHuZBvq/Ji3+LbgoNNXRYnsCM8PZGd9LUteP7Nd5jivJiGFswPJMzb2qjFth4qyBioKsm
	SjpMmqkgy8qynAo2IqWlvsvM8DpOJVU=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A02wOMy0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1F57A622D2;
	Tue, 15 Dec 2026 12:55:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E8651F01564;
	Tue, 15 Dec 2026 12:55:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797339321;
	bh=mbVPKf1HobIdfHTkQQKYSRsDkTkp90FNkY6PRmUYtTg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A02wOMy08Pq9JhCJg0Apmn44ddPQnCcos9sFF3SUWmBSir6tD+kmBNtoO4tEDaS0G
	 4oixGYrfpHA7uuCdIotVPuv39sk3JsKujIaK1/HpVAvX6h+BYNTjPyAbPWbLgTp7pO
	 S28E76ky5VaCNbLDOOkUWZxx5Edd5ldLXMsPwqnZUgr7rTaQQxFHbKzxPGMpY5/41Y
	 3HGGnWTnTEgL+cY0MQd4SKBaP5s7eprt3kjy0eDJg330R2bB1mNU0MrZxH+jNDoHVg
	 uHB3QGtINTClQjgh6JbD9oyHQsCGZ4DJVUlJIZ+qqwGhzer+xVc1IoB2VOnbap5lt/
	 IDNfiTkRNvKeA==
From: Sasha Levin <sashal@kernel.org>
To: Suren Baghdasaryan <surenb@google.com>
Cc: Sasha Levin <sashal@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian Brauner <brauner@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Abhishek Bapat <abhishekbapat@google.com>,
	Hao Ge <hao.ge@linux.dev>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org
Subject: Re: linux-next: manual merge of the fs-next tree with the mm tree
Date: Tue, 15 Dec 2026 07:55:19 -0500
Message-ID: <20261215125519.2417921-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAJuCfpGthqDB0XFtzsAXKKC8TOu+x0tpXX_qv6BLSEG=9JB-tw@mail.gmail.com>
References: <ayAFbiq0ReugLA_F@sirena.org.uk> <20261215004057.765865-1-sashal@kernel.org> <CAJuCfpGthqDB0XFtzsAXKKC8TOu+x0tpXX_qv6BLSEG=9JB-tw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: iks76qetmkpb76x5o4rjwd8go1tr848t
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7FF4840002
X-HE-Tag: 1797339322-407903
X-HE-Meta: U2FsdGVkX1+p7G70sZxY3vGng44gsZYeyqfzDsWWDaZaf0jAXBAgxm0gJ+IUanwkkEbUrhH9VWr3l0GAH+gfncLIU+KIdR6VInwuMx4qhDkKDsGwYk2Bt145UOUeZSWGbiCJSSJ+VZGDG4PRrOtq+st3Id4GKMLrDp8tI9S8holTV29mKFxpFXCfXIfHd1GP2DHndMj3I/+QIez/WkpKq40VGVAVcuAy22dfgPCXg5ZVLtXWYooTa34C9k0Zu6iy/VHYPOfXFWmBySRy+BGCh3eZelvzQ9E5AFTH3QMcyKDMjj1ZF0PFN7y9wZjlDBxOHM7Yl/N9rpFDfbu09J6ydDeKlosWUKT1dD4VecOiPJ32jWN7OhrO2/O0R6aOX7F+Juj6WoPj0ELzoTAqk2VA+oS+7UxvQkivxogfCJXsIcK2v3oks5o/FrNJ8E072bjVgrRh5ABXHeERfgVa+H1a8Etor4BUZTNqmKMRn/x5P0gNYbtuOTIAmBDdtoxMi+WwFEi7i1DUApUnR6XaP3CAlsefdFbg+5rgJuuumX0Kef9XRuOybho93Jb/12yFiBeCD2LAvRdungowpSDYGSHtO+mvYig9v9vxXyjstES03VWlXAHOoxoyVGgvZgcVkPEzsJVpTIlTecnDzWiIX98QzwRmV0WxvV9J0AEGCb4MEEjwf52n3CM2v/ZQuxOF3JtirenD4vkTx1vvprqF+CjkWAf7FqLYWRPg3i2hvslSj5ogg+HchTj/EQ++oIt56FTG28F2n81P+hUuyPtX0jg3LepiLyr4G3CRwVUN0gMdkPFfZHsPMse+zOUndUEGCmflUobRRRyH+xxxKt1A1A3/CvIysMuYXxC9TgjPiH/Ci1H/cpSohw5nmyXjkMHmuEFMogocNwIshdP5m6EhhMxjSg/Bq1fSwakmLUH5HcgNu2guevo/ZJZA02Ok34Khvn5AYm876xxzLA8B0caVKPV
 udvuG9Ut
 C2qPvW+yqdsRUkLnxhJQNmNPxjDgFv0Pu3X3fZSDCC1FQiMAKnbznqdu0e+PG2sQ6YSpdXNl/Yj94uyIL2WMwXWC8AxfNw+PpnCoHxN6P94NFYSJx9vpQCj3iww4Bkz8PT9l0lPAL9d0FDFsIzKX1++mkp2Vj+KKS3Me6qlx9q82BbuVCWxtxbYkOY8iXiUCCyGZuENLdxzcDBy1B6sygMhV4Cxs9vHxXIgubPr+vfeuivFMw/wSGvmeS/chgXqTGnQySq4BNtPXo/Y1iYBA81srsqY8rAAQbdnHpuY1esVZBfEhyP10WAmjpgpFBA3XQnk31d6XAFkazrQwhB9N6idw/IKapxDf4UbeubvXLHqKw4dGyPbvVedLiG8XcAO9MJb8NJ8aooeKfj/tTNoeZxttxQ+gKophEvFt902nnI8BlsdpeJtvg3DMP9Le0a2mcEZEK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 05:32:16PM -0800, Suren Baghdasaryan wrote:
>One point of confusion to clarify: Mark's email says that the
>conflicting patch is 9614a3959d6a7 ("mm/show_mem: avoid unsafe locking
>when reporting allocation profiling"). I don't think that patch is
>involved in this coflict, instead I think it's the "alloc_tag:
>Introduce IOCTLs to toggle allocation tracepoints". Please correct me
>if I missed something.

It's both, they're two separate problems.

The conflict git reports is only in the #include block: 9614a3959d6a
("mm/show_mem: avoid unsafe locking when reporting allocation
profiling") adds <linux/panic.h> and <linux/preempt.h> right above the
<linux/compat.h> include that d7c2fa638f96 ("alloc_tag: let procfs copy
the ioctl arguments of /proc/allocinfo") removes. That's the one Mark's
mail is about.

02b683caebd4 ("alloc_tag: introduce IOCTLs to toggle allocation
tracepoints") merges without a conflict, so git doesn't flag it, but
the new command ends up missing from allocinfo_ioctl_args. That's the
part my patch fixes.

-- 
Thanks,
Sasha

