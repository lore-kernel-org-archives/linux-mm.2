Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AB3F3606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RF92Leh7
Received: by kanga.kvack.org (Postfix)
	id 838366B05B6; Fri,  4 Dec 2026 22:54:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 80FFF6B05BD; Fri,  4 Dec 2026 22:54:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7262A6B05C0; Fri,  4 Dec 2026 22:54:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 39F4C6B05B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:54:05 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 991BA1401F0
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:54:04 +0000 (UTC)
X-FDA: 85508561208.12.24F6C83
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id F09F640005
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:54:02 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RF92Leh7;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796442843;
	b=MaGALO6nF5oiohzdqnaAqq37E3T97sABuVkGQYhlgsYrxk1nvJ0IqIrAeiI5yUHWrT5EN0
	p9rrmsIfrSIOnBcmVLF/KPV087tpp3CkKfE2KrNxss03yJnYtD5Rcvh/OmBRU0iNWxm7Zn
	fCcyllwDHiSLSFexLPddZ/apGPZ3W1E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796442843;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nV62HtlttzuY6qFeiPLadZRUqdOtYSTemdE90BZstI4=;
	b=lN4E9f2UxAEmwsokkAgyNl++cuOSR/N5z58F4E0DasvSQM9Q9a4mAXl1XNhNzAt58Izcsz
	0tKdbPkuyDlKK13fOKYJ7qUo07/+WJfPzwu6Vhmq4ryHH9v3Lk/gCc1Acq8/+t/ZGZjc7h
	/Cs4zruLhQkNUG2MvMbf3gtJ0fckJak=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RF92Leh7;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6D341612B5;
	Sat,  5 Dec 2026 03:54:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AD6C1F00A07;
	Sat,  5 Dec 2026 03:53:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796442842;
	bh=nV62HtlttzuY6qFeiPLadZRUqdOtYSTemdE90BZstI4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RF92Leh7ZrT65IWiD+jsUANmS23BG0n0XL0YSObmU0nqK04pswDucZVrXtKrFnuto
	 5QNVdJ8sNZum5aUCq0zTSQUowL8PpzhaP9vmPAXLO3+VV4tkPHEcEkPcv9pLotvCSB
	 r7f1Cb1yEVX53YrCQ0Y2TAe6sk2v+T3N2T3wgHGUsrgnU1orPyhAsx3UNRwZ7I0Izh
	 5c4at5VMwBLaJjACz4C1PMEyCKRIGUH7GQN8/Va0x6kWFs5GFMYc8mmqQn8vszV2sP
	 JAAypDE756fKXcArtKzKUyvyBek40FhSV88rGSYZBRvffvw/s4FKUvqIHZ2JnEHfhQ
	 /lnXrMRdl7ndQ==
Message-ID: <sashiko-outbox-251016@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v10 26/28] ioctl: Register the runfd ioctl range
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: bpf@vger.kernel.org, linux-mm@kvack.org, linux-security-module@vger.kernel.org, "Aleksa
 Sarai" <aleksa@amutable.com>, "Alexander Mikhalitsyn" <alex@amutable.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Alexei Starovoitov" <ast@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Andy
 Lutomirski" <luto@amacapital.net>, "Arnd Bergmann" <arnd@arndb.de>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ben Segall" <bsegall@google.com>, "Christian
 Brauner" <brauner@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "David
 Hildenbrand" <david@kernel.org>, "David Howells" <dhowells@redhat.com>, "David
 Woodhouse" <dwmw2@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Eric Biggers" <ebiggers@kernel.org>, "Georgia
 Garcia" <georgia.garcia@canonical.com>, "Giuseppe Scrivano" <giuseppe@scrivano.org>,
 =?utf-8?b?R8O8bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Hugh Dickins" <hughd@google.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Ingo Molnar" <mingo@redhat.com>, "James
 Morris" <jmorris@namei.org>, "Jan Kara" <jack@suse.cz>, "Jason Gunthorpe" <jgg@nvidia.com>, "Jeff
 Layton" <jlayton@kernel.org>, "Jiri Olsa" <jolsa@kernel.org>, "John
 Johansen" <john.johansen@canonical.com>, "Jonathan Corbet" <corbet@lwn.net>, "Josef
 Bacik" <josef@toxicpanda.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Kees
 Cook" <kees@kernel.org>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "KP
 Singh" <kpsingh@kernel.org>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Lennart
 Poettering" <lennart@poettering.net>, "Liam R. Howlett" <liam@infradead.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Matt
 Bobrowski" <matt@bobrowski.net>, "Mel Gorman" <mgorman@suse.de>, "Michal
 Hocko" <mhocko@suse.com>, =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, "Mike
 Rapoport" <rppt@kernel.org>, "Neal Gompa" <neal@gompa.dev>, "Oleg Nesterov" <oleg@redhat.com>, "Paul
 Moore" <paul@paul-moore.com>, "Pavel Tikhomirov" <ptikhomirov@virtuozzo.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Serge Hallyn" <sergeh@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Stephen
 Smalley" <stephen.smalley.work@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Valentin
 Schneider" <vschneid@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Zygmunt Krynicki" <zygmunt.krynicki@canonical.com>
In-Reply-To: <20261205032633.1702772-27-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
 <20261205032633.1702772-27-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 03:53:59 +0000
X-Stat-Signature: 4xod9uyy76j9qhki4az7dm33dp943ije
X-Rspam-User:
X-Rspamd-Queue-Id: F09F640005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796442842-115167
X-HE-Meta: U2FsdGVkX1/S0gUU6j02BqNwe1YoSms7kA4J86GrARJB6aebl7OEnupP+VGHVuRW2JGZB+mGdS/lI7kF+/XxM7ccGmVRsPgbw+4O1Fycn4d000wvf9PfcontJCDEBwjA5Uf1yKCgq/+ruZ3otljx4tR5szWUvG5q9xCIWzR4ojqgV+n5NPsvjymHZdz16EK2GNPhBYsgPkQL19Mhzz7Kr9eSbVQw4ti+Ht6h2Ll45xtB+d1e5kCOEekIuLjDOpacVaOMwuuMr2+91jgi4EGq3BocmiAjP2Cx6I0SSHxAPJm91ZvdZS3Ao7+GyQ9GCzoKl036I/AC/6pF1xvlC5YAyIpi3cwK2D8ZxLByJtbwH7vJXcndBO40aUQQOlX6iNKkORzmybtt3OYnbqcWtj356T2eGU0AUahczhWT4ppXjYCg7XZaZU5NLsTSOAaxQckqwYBs0bb2oShyRtBJdKE5U3l4FHsJT2fPe2mvQRJ+Y/e+e5y284ndqD7vCyp69MTmm31zjnBNiEtuK54QA1oHKbox7QrzGTaQ9H6SkIIKwoXIxDD4uQ74F72pjxNB9+nDsu187Cvy8AiMhhIfP9f5sRCQx1/dxFHEZccvgoL2cigMSLpFBqPosXmef99ZkNv5rL3cXsWj5LExjSVAg5qgmFjaee2WPQINRLC75BwZg1tFH9puX11gn7z8pIZ/2R9K53NPCJ9Hhvc1kXzLGc5VOXKQyrwUpFzHo9f6EgPXX75RYbm3DAKkXyCYAGSR1l5ef3ns0LuHUAfAUMXMi9c158L0N5z1MNC5rw0e+bRqnKVNMhtmqbv3L1/DjuKU2p8PO2JXFQ53F1R7pXjzUqV2sehfYzxS22vTKvgIfOEyjq4v2bKbL1Eje5FqmjATBA+RwhxddquaJDneHGscneglE13weoyKaV8y/v5guRqh+aovTN99boUmPIx+lEHmEAWiFUBePFvFUXSqLZbOCtX
 4QntUc7l
 Mh+jWYoz5GbydWZYTH+CyDLfSzRCNZtSJOCaCqCvkfUlBCGwwdMIcIvLrzSwJmE4Iexr7cyrXvtPvIw5YFdgUpD9wdAVRtZ8ojRgivBtai0swVbkRGElNFO/4TswuEuG8Qk1A7LCIWoJwbxsR9m1kYgPKS56TiKKauLkYc8l4i5nHRQFLI1rI57oydHnAR1iL6M9MyYWTbHMLm8Z75BxRfMKRH9ftyVvm/NWH2CvJA+KaJto/NR9/ll4Xl2/Nig/RgvQf1gZ7RuiRWuqn0PbewASI+VqtORrFyHNuRPF4hTST4vAe4WDmwvXBsAFbeNZUymWCET3lojVNuCd4kzgcyZxeVeW1wzd1NTrDCqlyvXSr510g5dqOLC9BTC3A/UrPiGKRzb745ngfl8oKE+MoQUc5OSryzl9RZXTzDwNMx31kUhEcx/Ckrv596DajyErxDeJoU83a8D+dgWVz0C+vxS9f2ASlZWSPIXoCxvztiGXStZSD/kjs8K9QFSvxiWsSd9NdywvIOQWBh1zjlyty8wTAv7HBmfCU3z0yzu93ATUmI5Vr5ORnr4I3td+ca+bbuJ7X6Ueq5eEtFnlk0w/pwAP6HGtyX5O3vB8GJgaQTgZDhWlmwF9Ups3fE2VU7ysm66mCKCm+P1dQoIAV0pQcOMNmq6XGFa/4VKm+8+48X1n70xUWQFJ0aa469gH1pwmLcMvcba0h/DmL6DWp4E6MRmiDyo1wWn4P5aevLNkzX3bZ8cM5uV3tzzKGIqMW+tvcEeyoyLy36QQ8cFHg8FYZgdpYfs4WN7ylzG/5j4h6Z/DnQyPNndFkG+bRp2cpxBEseWqLZXgL5P7AExaE/56+fs6jEl5jovPAHwuGjpjG8Qg45KAkXN+AWNolPnwCNUnStEZi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] docs: misaligned runfd row in ioctl-number.rst breaks Sphinx
  table parsing
- [Low] docs: commit message misspells RUNFD_GET_NSFD and
  RUNFD_SHARE_NSFD macros
--

commit 12f24bb8c444011258c204f7e19c1be777f577f1
Author: Jarkko Sakkinen <jarkko@kernel.org>

ioctl: Register the runfd ioctl range

This commit registers ioctl magic 0xB9 (sequence numbers 0x00 through
0x0F) for uapi/linux/runfd.h in the ioctl-number documentation table.

> Reserve ioctl magic 0xB9, sequence numbers 0x00 through 0x0F, for
> RUNFS_GET_NFSD and RUNFS_SHARE_NFSD.

[Severity: Low]
The commit message refers to RUNFS_GET_NFSD and RUNFS_SHARE_NFSD, but
include/uapi/linux/runfd.h defines these ioctls as RUNFD_GET_NSFD and
RUNFD_SHARE_NSFD.

> diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documen=
tation/userspace-api/ioctl/ioctl-number.rst
> index dbe4620409999..ee1f8cd048c27 100644
> --- a/Documentation/userspace-api/ioctl/ioctl-number.rst
> +++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
> @@ -385,6 +385,7 @@ Code  Seq#    Include File                           =
                  Comments
>  0xB8  01-02  uapi/misc/mrvl_cn10k_dpi.h                                M=
arvell CN10K DPI driver
>  0xB8  all    uapi/linux/mshv.h                                         M=
icrosoft Hyper-V /dev/mshv driver
>                                                                         <=
mailto:linux-hyperv@vger.kernel.org>
> +0xB9  00-0F  uapi/linux/runfd.h                                       ru=
nfd uAPI

[Severity: Medium]
Does this row start the Comments column one space too early?

"runfd uAPI" begins inside the single-space column margin separating
Include File and Comments, which causes make htmldocs to fail with a
malformed table error.  Adding one space after uapi/linux/runfd.h
aligns it with the surrounding entries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205032633.1702=
772-1-jarkko@kernel.org?part=3D26

