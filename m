Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47D7B606A690
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 15:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRx2Gun/
Received: by kanga.kvack.org (Postfix)
	id B0C206B05BB; Sun, 13 Dec 2026 10:07:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE4326B05BD; Sun, 13 Dec 2026 10:07:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D3CA6B05BE; Sun, 13 Dec 2026 10:07:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 74A246B05BB
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:07:44 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id DB246140DEF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:07:43 +0000 (UTC)
X-FDA: 85539289206.30.8F07B6D
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	by imf14.hostedemail.com (Postfix) with ESMTP id 0D52B100019
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:07:41 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="sRx2Gun/";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.174 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797174462;
	b=dcloXzksUg6HBn3N24XhQ9RRnkOTFK7FGEsvtZohvCXmjYvOpQFYkDXTTo2T/mMqKkcTN7
	7EWB2mH0pRCFLG/YYpszPAuI4xKzWKw+LDqpDZSli7gEF8ZkEteTDKsbAlujVHGcEuB6Yv
	W4DchlVWBDdKBARaziCf3Sa6NS9rxIY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797174462;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bgYHz6i58Qef3K+yPFCAy+ZXZcw3kYCd8W/xe7PJv4E=;
	b=YlVHt0oZItjvwe7zXduCwkaXuuwpHbj9pobAqzfpfPsU2bd5dPucZDh4giU5Wlorv0QrJx
	wNQlpD92Bc8O1kg9FMGPgYjeVg4ymbamZNRo8XyO1/pjX3JFeCDcArkN1uetRT5+Lnj4Ap
	DISDCVV8XMmN05aqspbdoRJdMt3Xp48=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="sRx2Gun/";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.174 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38747f42472so3851434eec.0
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 07:07:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174461; x=1797779261; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bgYHz6i58Qef3K+yPFCAy+ZXZcw3kYCd8W/xe7PJv4E=;
        b=sRx2Gun/MgppmgYDscVK2tg/G+xBsItntrPyHY1yG8ZbCavj52+yYXJXrGCO7BiVJ/
         vmmVUHJez1aA7cPAJpeTAKWB2SpfkOMRhvXwDsy+m8sAxcl+foWunzQDfZAjE12OR9+n
         Jaj8x89hbphEbo4wuF4Gnn8JiWMZ4gGlYAxO9vBNNbU3Gom1d1YFendhpHAR445a4vce
         UNmRAeoeo5y0UA3AATjqaCmi+PnT2SQMFVIwJxQaKlisBUZ2dcq6YVHIbcEF3ECkgiHg
         hmYj83AYKq0NkXjs26KCGkt7kKYGHhtxhevuig5AHAdEDM0/FpbvjyKdsEGCFcY6fbvw
         Mu+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174461; x=1797779261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bgYHz6i58Qef3K+yPFCAy+ZXZcw3kYCd8W/xe7PJv4E=;
        b=KJuwNgK7qGe7KYRQGimKS7p3pb0EQUfnoLxP7KZQ9WU4UTP9l8y1Obz5IqfvwW8vSd
         iw76NSFvxSfBpYM4eA5QmxWyKSq9pDQPaQoiK6nIEmXvxIMUAL7glp+bizw7DzQmWapn
         L3v9CHT4CmbrTCULMjlVq7zIdrxVpxZtdiHyIkXvRMLMvSkaxsRXgHz7MNnC4HpzqYvn
         AWDDzvIEXi375zIYyy67l/FfQcdEKlIzts365aMBtx1bLJs0Q6PY33GcBZtOko88nHdp
         JDI7uLCP2UW5IATM/bmTQItZUKxbcZOzrQJo8grRDTl5QMOhzsyzyNPmZfVCpKd3KGvX
         7zhA==
X-Forwarded-Encrypted: i=1; AL+hErHisbOQ5V/rO68I3SWfgVkBTeVFW2FVcY+Z8BfnnuwG3A68KqvY3Itnvr9CDSOMZDT2YFkt2BOJIw==@kvack.org
X-Gm-Message-State: AB4q+uF+Vf7+a2yXm19m3RbLastAEyIdFPgbIJmYsUYeMRoDiQxxIIom
	pbldCKodyhTef0yEl6LKWYlOfd4gce6elCCGfTAgO/3XYm+Hri2DFniA
X-Gm-Gg: AZFdTZdJcTIbOEVDhxMtnBYt5gvdyjWkw47ZMv584m99PWELkyMO3FNBS7EQTmox4bW
	bmlzvEzJtzh9rVgrVRN16nC6adiU9rEzRrRlTcyDtZlu8XZS3Wy/JGs9cH69CEhTWZflZeF0Wee
	7Fa02jnlD6GPZcscNbCIxUjfTWYLx+hGckGvy0O20nCkHjXeLXB+RybN9JGMeJB2grXdvCMZXB2
	WkUlL7x+E+NMr+nXTLc+7T1wsGtLWNJmNzSd5C4P0eQzL2VKaXIyHQAITcu2EbvsEoVxK5veRkl
	AYQ/GGWgLoQdNx34jnPXLe+mgS4ivbYjgsHCxRHeGDM2zbmAIlwwXb51CRrqWMb24quEokdpq68
	oNj+jKnmpZgeVCP30/yKPpsVpBvik3fGzCNruDfckep1eCxON3dTz3piUiwRy4aWx/rLJRMbwv9
	r1YIsHqaeTuaciCf1yV07GXNmblxb8RQNeIczn9kwPxShYT1qmen6eK++XHAxsuUPRAzf0K9cPW
	PTUUjdDf66erio3TrO2svLk1eORKq3NiF6euba8ShfEfMbQq5owZj7i7HoChmjaGVVH6nN9JIdd
	1oPf7vqPne/XOgDj+Y2VofyfYxfllSNFgCU=
X-Received: by 2002:a05:7300:2145:b0:388:1c1c:1daa with SMTP id 5a478bee46e88-389fc98da4dmr4930799eec.35.1797174460789;
        Sun, 13 Dec 2026 07:07:40 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm18536129eec.22.2026.12.13.07.07.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:40 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-mm@kvack.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [PATCH 3/3] dax/bus: fix self-deadlock when devm_add_action_or_reset() fails
Date: Sun, 13 Dec 2026 20:37:17 +0530
Message-Id: <2eb7b4c2051bce0d1e97903eee938e013cbdd4b3.1797170921.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797170921.git.ritesh.list@gmail.com>
References: <cover.1797170921.git.ritesh.list@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 0D52B100019
X-Stat-Signature: czm75q9h6q9wpfmmfti5w1xbhh1r8hbp
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797174461-469870
X-HE-Meta: U2FsdGVkX181gpF/FAkHqTNKZQFxg3C9d99uTSTpW3J/XXw9h34TYO8k/gZMJDohX6qfKb5W+ibxgWueiwR4kv7t5KpxubFsdRGyBIOYbYgNzQyeilR7HQ9LHtsGPLsxUArcsRnOeRE73DHtmyj59/5b4s1fND32XOgriESAnvSW0+ylXVPFj368E3yFv/PFEzmzNpxXrqeJ3FrJgI9DSWjhHAf1r8crPOTnRmC3/WWfZvFAEQYZKd4W/wc8h+C90jfk9E3EwhGeWdBVk4HD7NFL/s7X8WXHUa/bpC35UQG984DzOwt7/Nuj+elIbs32Exyp9J9mlRYFQVparcbo3tCSUkeE2HdlZxbenicEhzoB7yLtrMjYnrYewMTUWCyEicxiTCmJNaCfaBB766rPJpre66lNEmsFkQn4ZqM45lDvjsd1F17cgo2GbgWnqPhk2Fx5+OSdKbgsrnjvR/ULKW6G7IYDyhvlNDt3wFlKjWxYp4EySXZo1R94DzqEdKOaaIjEr8WlThPmsi4L6QdHxCFKbeQAk4rOsWwFSx+l5wRN61cmQhx/fbz1Ao2GYak5AAYWeLybDxz+9xRPDVBG+v0cOuQ/0smGZdyqDfWtUBX6V3C2IH5P8xt3z3JLCvOJbucsmptK5T6Y0eWGZLiOcJ9gr2fgX3FZxJzZgdwAeu/+1eho9/fSPGh1dzvu6EWMP0gom6yW/HQNGLXOO/6Ee1KL8Uqtwx0kRMTrOz/n8ZO3npFGjqgP58OacG41tPTZyS4vPNOvdCcU21odFoSdXkgBljCra/b/QVHbvH2MR5YsDeE8ctkPY7bi+g7ZNs3fC+1g4QlJ3HOBgLXFzO0FZ/HOD95YS1Rarh52iUBj0F1X6quiSdCSL+cp4t5LfdE2qbxFHzry/0q9kvx1QVR3iaY6gB7R6Fpt5kSiFhNWk1HqYZ8EQDOwjPNbEoFE8Lgp9KxlZTlPVJLls8dDBwX
 NuvAW2XP
 ttPRuCNHaKXMxpeMVSewgGFUfQeRSZLCVI9y2Y+7jJtcRdfzE6k88VJhKff3fomkWs9VtK+O1vezzQrEstghcnwD4aFUPaECp4trvSiLTS3kxU1ogzhXLDS5/R8LhrAoE6xikJunZz0nCsniPfrWsjhbRRK/AaKAHJ4a1NNs597by93jqLhqA9CHCtSvMOaFXxLdTIgcqkuFMPproDrORUsxwbjIYomZOyzwc+FfzTbQwLJkgdlExsM83g5SQyoliu5krQoRg1tqrLcYzvYnwuz+P1R6wPseB+/lmNDxg/wp8Wcbobw1VtcfiWOfXgYeVF1dy8e5Jqejl27zWbqOmo0hsr84UKUfO+LSiAJCTNkucdqv5EGLxsTWGRzdWete+DpYI5RfV2pNV/c03SQutaXF6Wuenr4pLCjCAIwFSQGVlouGz6vgGMR+2a5evvUAiU2+Bzkv0PJRaAJ8WpQjrZpJf9jSn628fX2GD9nYXDaG2LmM9dBXCYDJBI4Ug4CYR2FjdAUjZ48SHhSfioq7kZ6MZMBK3lYIKRtYKLuBK1gd/vp28v1AKgul5KFBrQ985mtnCJa77OgjH02juFdhKN+OHYZ7vvoizd5buPEJr2s0L8dsShLo3scMSjkDYeA6DKgb6LZ6IL9H3eKsPHVYVJQ4f+TJVPZkd168hg4vfXvS5CGmRQQbREs+DVpZ4SI1En3T2Sgn8zLV+UIrAuD88bwTfHGkVM0KzRAnUcWGw9eZfH1bWdQly+nBsHQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__devm_create_dev_dax() runs with dax_region_rwsem held for write and
registers unregister_dev_dax() with devm_add_action_or_reset(). When the
devres allocation fails, devm_add_action_or_reset() calls the action
right away and since commit 6f6544f27e41 ("dax/bus.c: fix locking for
unregister_dax_dev / unregister_dax_mapping paths") unregister_dev_dax()
takes dax_region_rwsem for write unconditionally. The task then waits
for a lock it owns and the bind never returns.

Use devm_add_action() and undo the registration by hand with the lock
held. Basically the same steps as unregister_dev_dax() and the rest like
the ranges and the last reference released by the common error exit.

Fixes: 6f6544f27e41 ("dax/bus.c: fix locking for unregister_dax_dev / unregister_dax_mapping paths")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 drivers/dax/bus.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
index 7c750665ae74..be0f2bf23302 100644
--- a/drivers/dax/bus.c
+++ b/drivers/dax/bus.c
@@ -1539,9 +1539,12 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 		goto err_put;
 	}

-	rc = devm_add_action_or_reset(dax_region->dev, unregister_dev_dax, dev);
-	if (rc)
-		return ERR_PTR(rc);
+	rc = devm_add_action(dax_region->dev, unregister_dev_dax, dev);
+	if (rc) {
+		kill_dev_dax(dev_dax);
+		device_del(dev);
+		goto err_put;
+	}

 	/* register mapping device for the initial allocation range */
 	if (dev_dax->nr_range && range_len(&dev_dax->ranges[0].range)) {
--
2.39.5


