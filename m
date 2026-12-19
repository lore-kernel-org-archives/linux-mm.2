Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3F3D606A332
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 12:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpJ7Y3Xf
Received: by kanga.kvack.org (Postfix)
	id E3B4D6B05BD; Sat, 19 Dec 2026 07:55:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DEC076B05BF; Sat, 19 Dec 2026 07:55:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D29046B05C0; Sat, 19 Dec 2026 07:55:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B8D716B05BD
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 07:55:39 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 445861207BB
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 12:55:39 +0000 (UTC)
X-FDA: 85560729198.15.4A23ED9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 9D78620006
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 12:55:37 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZpJ7Y3Xf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797684937;
	b=XN3TrDnTBE+JisIMkJED3cWxd2JkmZpI6vmGx0pkUeAK00iKZm01UbvfN/soBNXYTN5tLx
	5e/hb6PO3PMkGxLVB0uqrdfeh0T3itMFquUr6Do5NtB4d5pcWpzB5wOxWhzzdQc5M6Yf/G
	eWd1i9oYNHt4YrmgF0MxpEdCmdmYAQg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797684937;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=whA//eQM/py1jBNdWqDze37Ooeq0pRUwlTxkjaG4fwo=;
	b=AxFOqNYEk7avuzgOKqIUCsdigu8tMwsBv1ORmSGiKMDQOmbeCWNPpnDogZ4W5x8IPh6TlI
	1Kg8F20NJysgsN6WFfAXJV5R8Zdofvf07JD6mm6AOFbZctlFRizE8yl9L5U95C5xn9UawD
	vUs8aMGEVNKMSea7NTz/Q6C/gB8/6Tc=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZpJ7Y3Xf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DF11940522;
	Sat, 19 Dec 2026 12:55:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5125E1F000D9;
	Sat, 19 Dec 2026 12:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797684936;
	bh=whA//eQM/py1jBNdWqDze37Ooeq0pRUwlTxkjaG4fwo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZpJ7Y3Xfwjy59mBBMVJXnhA/OqJ2j2TCB2p+qPL0eHNBXhSn/JN22DDazt09u/xUN
	 gq4safr9W0XbKuPXUi0pBO4TRTgCdlgPS+X7lP61xaS/HvTTLzNPn69EopxY3WB04J
	 +dOseXbvjSkm+tTed7qkElAW2kjjb5QNgZKpdBMhhCuujI53XWg9Ea5DlhmtpGW+5S
	 qIbAsp8KhTUeOw7Dby05PVrqilvaCa0lu5sNZobinSFQO5sGFEqKlKQuAQNYSU4vLz
	 M2nP3LPMPweWNheJcn/hb/2A5KFbGz/EgT/4YLnzxlwUCufIq5ndt4MsKdicUatSOG
	 dfXPvForgUXuw==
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
	syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com,
	"Heiko Carstens" <hca@linux.ibm.com>,
	"Vasily Gorbik" <gor@linux.ibm.com>,
	"Alexander Gordeev" <agordeev@linux.ibm.com>,
	"Christian Borntraeger" <borntraeger@linux.ibm.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	"Eugenio Perez" <eperezma@redhat.com>
Subject: Re: [PATCH RFC 06/83] pipe: annotate racy checks
Date: Sat, 19 Dec 2026 13:55:26 +0100
Message-ID: <20261219-kursrutsch-aalen-seltsam-8f739d781221@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278544@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-6-363587629cf2@kernel.org> <sashiko-outbox-278544@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=365; i=brauner@kernel.org; h=from:subject:message-id; bh=whA//eQM/py1jBNdWqDze37Ooeq0pRUwlTxkjaG4fwo=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJn6/AXmYOyhuPBdTZfNzaAgO4Zi5kUJFRhfIN SHmHbORH4mJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayZ+vwAKCRCOsFbVPuyx LeJQD/488cs0uJ3ZPe499XyKPrdhkzkLCD4zQGCoSZVrxnxlo57OQgG0DWZaDLibdBJxxq2ywTc DfMReBkaIyc13NeLL+s34fzddN+JPe6uTCb32SpSlpyPqIF6JiUV13sGoE4+t6deHm0djD6R+ZQ KdQ3naFP2bIIsTvBwNq6GC9ukPI/F0hf4UPNz83Yihue2GbigFhjSPrfkozUBUPUrhLWQ4w0gp1 DgrAPrblAMP8zxb8HA5sGnDNNooyYmeaGg4ijEFqKfkT9D416UQQIXoVEk4OK2iba1BJS33ORzz VIh3lwoLrOBTiwwBtI35S6bBt2+1sJ/QaPIQAIxY+8dd+W/OXaycn1sYPEFks7EbCWoadN/mENb xzxi84xKu0lTFrQEf2pUf2CRotIA9qBMV7istvUL1cade8Hyilvk5Bi5L6V/2p036KPyPhOUlUB 30JxPqhYhK+ifH222XdmsY3z2H7ZkXc6RloTld4x/3dv6PEQozFMwzKAikEl4+jEXAT2IeBpTar CxLK/J+akxymr6v3SZynCQZef83cZ/35q0Glw4RFwbsAJKvUdN7tgDZZgTHORtkA7lbJ7mpJanc Gi6b3g4IPEE7eUI0QmsoWtOK+5osUFDGWXOI3+ABnOtdmhnED73H4h5lLRv7DguicJ10/mZAjcg GiH
 l00vpCCH
 KYOg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Stat-Signature: dass17c8n663u1kz4unfchpj8tupjdb1
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 9D78620006
X-Rspamd-Server: rspam07
X-HE-Tag: 1797684937-254476
X-HE-Meta: U2FsdGVkX1/uGilO5zQa+ejaTPhPfjZlLBk/ng1xrPIszoHK3b6IRq1JNiEKXVtXrgu3Wxy9E53jggoXnLNwKPLdCUsnd4mqOAzZtxtVM151dDsUD3B7oJULo6K9xRMSUk74kPuc3E6w2ubJ0lokH6wx1AkiX2oi0DN01F3YL2XOnsHDapxge5w9IgqpG8BpZXsdYfshhQb4V5CRRpPJOrcRfA5lLAwDjynldGBt+wGKeavu3/GdLQHdbMOi2nXSr6IpPccGZG4pOtDIEfa2pLdEItDJTKQUfrPbsCeTQu4d9Y/xVIV4luEg25yGW4z1hYMCutstC6/wkQPRzsGYx1B403NrfwsWUH8rPK0dHBwjBfGa/a1tRF3KJ1hl4vkyJZgc14T3Gau0p0LWYMAcM2gXFc5zXc4CWvWYDyl78vBoIeXWxM9VoQzXuNXe85fX+GVXnYvhHhgrhMdzLJZMKX0N1wRD2i02MllNwb3wWzZkekcxIisL2NuKjZSuVGZCMwbGbaLCqCcSSe8Hej1ZvbxeMwcSU3hUp5pfL5YCxvwQZMBszZUdU3MBG72i8zlDB4M6gi5PNOgkwMbPoY1olTNaqNPPAmpowv3lLRzAcUl+Nzuckz1c0rdB/KCxWPJ3JwU8CyHmYi2/Tz81K8HS1TepD1fZlOS+pkTVGmhCyrMtDISd0fFMrJ4RyscQWJ8Qd3DTaLP/cqXVbtepKPDhRlB64C5Hfk0v2k1bBNldKD/q4LisPFmUAFZXnNb2MrnatNnJPb0mJgm+fwm1Z3LwhcSWIhSUbIIygHPGKmopOAtbY26qDHLmysXcP4fOY/6SkFHt7ahPcAfENCK/rQOomvwfU3GtYdHLwIjgpe4F58IN4Dz+GXL0PMN+CBB5/IMDzv6bvgNtQdSEgDnPxPRmA+gsmT9+B19Jcej+oAao/0ZLnWzvUv1UMW+zj2XuiuEzF5s+xFpg1idkH4gCp99
 s1yL83RY
 5Gyy4ZmBL1HXPoYVM1oD/xVK2nZHOIvrvzkKcPNtAu3lUmkTVSoyCTLCjDfsIdxMb2O48n//ih3JIJ8IWO4ccJmDOtpvp3WPZ0OZj/YMC8qnfZiiQRxJF9SVjBOQ07FPvmcuOWCoGSNFFDB1atTipkRSI1iJewmJFMgrS2mu0N2Gn4Hvrt4ndWYY1MP+jTGxFjsqrWMQef9poy9cj1C2ySMUH1lNk79OQpq5jsgK42An/8RHkbytK1Pv8dHrRUzlMZyDMyvBnculeH6+qFj79ILd/sxCmiPJ24DLo8KSrFzdg0OpIdUpwpGttqS32qZGyZOjRXWchPf5FAfneLz0CW6CYAPNPPOlMPUUe14H7PL+abGojc7l3XWmhqVByGpvrMiCvzVUFyoJ6fS5t00hIH9oJYVgOp09PsDxC746YVYSjZOWbwGM04huhx1lutS3mbgZqASWMB2rdLOlOKRSrNipmG5hdXiqJ0BCPRUmNz/X0ZjH+vqj/LDHQWaQb1wJdSqyY9sH5dkDFhyycvW5S3TPlz1z/2YKjz7DVSZYa2T/DJ8UaXTpXOB+lM8Ssn33UdpByWkVIwt3sIfUpBgwXEps5lEo3klGdD+FK1AOZmcqJJtHsDijMaWHH+JPO8UpuJ4s3H+PkMb/I3bU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:39:18PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should the concurrent writers to pipe->readers, pipe->writers,
> pipe->w_counter, and pipe->max_usage also be marked with WRITE_ONCE()?

No, pipe_readable() and pipe_writable() pair READ_ONCE() with the same
plain writes on mainline. Only KCSAN_STRICT reports that.

